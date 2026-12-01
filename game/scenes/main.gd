extends Control

signal pick_up_item(item)
# signal new_customer
signal order_completed(order)
signal assemble(item)
signal dialogue_finished

var held_item: String = ""
var burger_items: Array = []
var current_order: Array = []
var active_ingredient: int = 1

@onready var buns_popup: PanelContainer = %BunsPopup
@onready var buns_list: ItemList = %BunList
@onready var condiments_popup: PanelContainer = %CondimentsPopup
@onready var condiments_list: ItemList = %CondimentsList
@onready var zombie: TextureRect = %Zombie
@onready var zombie_dialogue: Label = %ZombieDialogue
@onready var order_label: Label = %OrderLabel
@onready var score_label: Label = %ScoreLabel
@onready var timer_clock: TimerClock = %TimerClock
@onready var patience_timer: Timer = %PatienceTimer
@onready var impatience_indicator: ColorRect = %ImpatienceIndicator
@onready var animation_player: AnimationPlayer = %AnimationPlayer
@onready var audio_player_sfx: AudioStreamPlayer = %AudioStreamPlayerSFX
@onready var dialogue_timer: Timer = %DialogueTimer
@onready var impatience_timer: Timer = %ImpatienceTimer

@onready var ingredient_one: Node = %BurgerItemOne
@onready var ingredient_two: Node = %BurgerItemTwo
@onready var ingredient_three: Node = %BurgerItemThree
@onready var ingredient_four: Node = %BurgerItemFour
@onready var ingredient_five: Node = %BurgerItemFive
@onready var ingredient_six: Node = %BurgerItemSix

@export var growl_1_sfx: AudioStream
@export var growl_2_sfx: AudioStream
@export var chewing_sfx: AudioStream

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
    Global.reset_game()

    dialogue_timer.timeout.connect(_on_dialogue_timer_timeout)
    pick_up_item.connect(_on_pick_up_item)
    Global.new_customer.connect(_on_new_customer)
    order_completed.connect(_on_order_completed)
    assemble.connect(_on_assemble)
    patience_timer.timeout.connect(_on_patience_timer_run_out)
    Global.score_updated.connect(_on_score_updated)
    Global.game_paused.connect(_on_game_paused)
    Global.game_resumed.connect(_on_game_resumed)
    #Global.patience_decreased.connect(_on_patience_decreased)
    #impatience_timer.timeout.connect(_on_impatience_timer_timeout)

    buns_popup.visible = false
    condiments_popup.visible = false
    order_label.visible = false
    impatience_indicator.visible = false
    if Global.completed_tutroial:
        Global.new_customer.emit()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
    if !Global.is_paused:
        timer_clock.time_left = patience_timer.time_left


# Functions to handle game events such as item pickup and new customers

# Called when an item is picked up
func _on_pick_up_item(item: String) -> void:
    held_item = item
    print("Picked up item: %s" % held_item)
    change_cursor_to_item(held_item)
        

# Currently in used
func _on_new_customer() -> void:
    reset_patience_timer()
    patience_timer.start()
    Global.new_order.emit()

    if animation_player.is_playing():
        await animation_player.animation_finished
    #move zombie from left to center
    animation_player.play_section("new_animation", 0.0, 1.0)
    if audio_player_sfx.playing:
        await audio_player_sfx.finished
    play_sfx(growl_1_sfx)
    
    if animation_player.is_playing():
        await animation_player.animation_finished
    do_zombie_dialogue("Foood! Or you will be food.")


# Functions to handle burger assembly

# Called when adding an item to the burger by pressing on the assembly area
func _on_wrap_button_pressed() -> void:
    if held_item == "":
        return
    assemble.emit(held_item)
    active_ingredient = active_ingredient + 1
    burger_items.push_front(held_item)
    print("Adding %s to burger" % held_item)
    held_item = ""
    Input.set_custom_mouse_cursor(load(''))

# Called when the burger is completed by pressing the done button
func _on_done_button_pressed() -> void:
    print("Burger completed: ", burger_items)
    if burger_items == Global.current_order:
        do_zombie_dialogue("Yum! Safe for now.")
        order_completed.emit(burger_items)
    else:
        print("Incorrect order. Expected: ", Global.current_order)
        do_zombie_dialogue("Wrong order. Game Over.")
        patience_timer.stop()
        patience_timer.timeout.emit()
    discard_burger()
    burger_items.clear()

# Called when the burger is thrown in the trash
func _on_trash_button_pressed() -> void:
    if held_item != '':
        held_item = ''
        Input.set_custom_mouse_cursor(load(''))
        print('Trashed item: ', held_item)
    else:
        print("Discarded burger: ", burger_items)
        burger_items.clear()
        discard_burger()


# Functions to handle customer orders

# Called when the order is completed successfully
func _on_order_completed(order: Array) -> void:
    print("Order completed: ", order)
    var bonus_points: int = patience_timer.get_time_left()
    var points: int = (order.size() * 10) + (bonus_points * 2)
    Global.add_score(points)
    Global.order_completed += 1
    print('Amount of orders completed: ', Global.order_completed)
    
    # move from center to left
    animation_player.play_section("new_animation", 1.0, 3.0)
    
    play_sfx(chewing_sfx)

    # Global.current_order = []
    Global.new_customer.emit()

# Functions to handle selected ingredients from UI button elements

# Toggle the list of selectable bun items upon clicking the buns
func _on_buns_button_pressed() -> void:
    buns_popup.visible = not buns_popup.visible
    condiments_popup.visible = false

func _on_pickle_button_pressed() -> void:
    pick_up_item.emit("pickle")
    condiments_popup.visible = false
    buns_popup.visible = false

func _on_patty_button_pressed() -> void:
    pick_up_item.emit("patty")
    condiments_popup.visible = false
    buns_popup.visible = false

func _on_lettuce_button_pressed() -> void:
    pick_up_item.emit("lettuce")
    condiments_popup.visible = false
    buns_popup.visible = false

func _on_cheese_button_pressed() -> void:
    pick_up_item.emit("cheese")
    condiments_popup.visible = false
    buns_popup.visible = false

func _on_condiments_button_pressed() -> void:
    condiments_popup.visible = not condiments_popup.visible
    buns_popup.visible = false

# Functions to handle selection of items from a possible list of ingredients

func _on_bun_list_item_clicked(index: int, at_position: Vector2, mouse_button_index: int) -> void:
    var selection: String = ""
    match index:
        0: selection = "top_bun"
        1: selection = "bottom_bun"

    if selection == "":
        # Shouldn't happen. something went wrong
        print_debug("Selection is empty. Shouldn't happen..")
    else:
        pick_up_item.emit(selection)

    buns_popup.visible = false
    # reset selection
    buns_list.deselect_all()

func _on_condiments_list_item_clicked(index: int, at_position: Vector2, mouse_button_index: int) -> void:
    var selection: String = ""
    match index:
        0: selection = "ketchup"
        1: selection = "mustard"
        2: selection = "mayo"
    
    if selection == "":
        # Shouldn't happen. something went wrong
        print_debug("Selection is empty. Shouldn't happen..")
    else:
        pick_up_item.emit(selection)
    
    condiments_popup.visible = false
    # reset selection
    condiments_list.deselect_all()


# Functions to handle burger assembly and display

func _on_assemble(item: String) -> void:
    match active_ingredient:
        0:
            pass
        1:
            ingredient_one.show_ingredient(item)
        2:
            ingredient_two.show_ingredient(item)
        3:
            ingredient_three.show_ingredient(item)
        4:
            ingredient_four.show_ingredient(item)
        5:
            ingredient_five.show_ingredient(item)
        6:
            ingredient_six.show_ingredient(item)
        _:
            pass

func discard_burger() -> void:
    ingredient_one.hide_all_items()
    ingredient_two.hide_all_items()
    ingredient_three.hide_all_items()
    ingredient_four.hide_all_items()
    ingredient_five.hide_all_items()
    ingredient_six.hide_all_items()
    active_ingredient = 1

# Functions to handle patience and score updates

# Reset patience timer to global patience value, may decrease as game progress
func reset_patience_timer() -> void:
    update_patience_timer()
    patience_timer.set_wait_time(Global.patience)
    print("Timer reseted successfully. Time set to: ", patience_timer.get_wait_time())

func update_patience_timer() -> void:
    if Global.patience <= 5.0:
        pass
    elif Global.order_completed <= 5:
        pass
    elif Global.order_completed % 5 == 1:
        var amount: float = 5.0
        if Global.patience <= 10:
            amount = 2.0
        print('Gloabl patience decreased')
        Global.decrease_patience(amount)
        do_zombie_dialogue("NOT ENOUGH. MORE. FASTER.")

#func _on_patience_decreased() -> void:
    #print("Patience decreased. Current patience: %d" % Global.patience)
    #impatience_timer.set_wait_time(0.5)
    #impatience_indicator.visible = true
    #impatience_timer.start()

#func _on_impatience_timer_timeout() -> void:
    #impatience_timer.stop()
    #impatience_indicator.visible = false

func _on_patience_timer_run_out() -> void:
    patience_timer.stop()
    do_zombie_dialogue("YOU. ARE. FOOD.")
    # give some time to mourn
    await get_tree().create_timer(0.8).timeout
    game_over()

func _on_score_updated() -> void:
    score_label.text = "Score: %d" % Global.score

# Placeholder button for testing certain codes before implementing "Test" button
func _on_generate_order_button_pressed() -> void:
    # print("Current Time Left: ", patience_timer.get_time_left())
    Global.new_order.emit()
    Global.order_completed += 5
    reset_patience_timer()

func change_cursor_to_item(item: String) -> void:
    var cursor_texture: CompressedTexture2D = null
    match item:
        'top_bun':
            cursor_texture = load(Global.TOP_BUN_PATH)
        'bottom_bun':
            cursor_texture = load(Global.BOTTOM_BUN_PATH)
        'pickle':
            cursor_texture = load(Global.PICKLES_PATH)
        'patty':
            cursor_texture = load(Global.PATTY_PATH)
        'lettuce':
            cursor_texture = load(Global.LETTUCE_PATH)
        'cheese':
            cursor_texture = load(Global.CHEESE_PATH)
        'mayo':
            cursor_texture = load(Global.MAYO_PATH)
        'mustard':
            cursor_texture = load(Global.MUSTARD_PATH)
        'ketchup':
            cursor_texture = load(Global.KETCHUP_PATH)
        _:
            cursor_texture = null
            print('No matching item found.')
    var cursor_image: Image = cursor_texture.get_image()
    if cursor_image.is_compressed():
        cursor_image.decompress()
    var aspect_ratio: float = cursor_image.get_width() * 1.0 / cursor_image.get_height()
    cursor_image.resize(64, int(64 / aspect_ratio), Image.INTERPOLATE_NEAREST)
    Input.set_custom_mouse_cursor(cursor_image)


# Functions to handle game state changes

func _on_game_resumed() -> void:
    if patience_timer.paused:
        patience_timer.paused = false

func _on_game_paused() -> void:
    if !patience_timer.paused:
        patience_timer.paused = true

func game_over() -> void:
    Input.set_custom_mouse_cursor(load(''))
    Global.change_scene(Global.GAMEOVER_SCENE)

# Functions to handle audio playback and dialogue

func play_sfx(sfx: AudioStream) -> void:
    audio_player_sfx.stream = sfx
    audio_player_sfx.play()

func do_zombie_dialogue(dialogue: String) -> void:
    zombie_dialogue.text = dialogue
    zombie_dialogue.modulate.a = 1.0
    dialogue_timer.start()

func _on_dialogue_timer_timeout() -> void:
    dialogue_timer.stop()
    var tween = create_tween()
    tween.tween_property(zombie_dialogue, "modulate:a", 0.0, 1.0)
    await tween.finished
    emit_signal("dialogue_finished")
