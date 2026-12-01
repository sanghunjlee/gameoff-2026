extends Node

signal score_updated
signal new_order
signal game_paused
signal game_resumed
signal new_customer
signal patience_decreased

const TITLE_SCENE: StringName = &"uid://buygd0g5uuhvw"
const MAIN_SCENE: StringName = &"uid://bdhposm1k8t6u"
const GAMEOVER_SCENE: StringName = &"uid://dk7rnnaia45av"

const TOP_BUN_PATH: String = 'res://game/assets/burger-ingredients/bun-top.png'
const BOTTOM_BUN_PATH: String = 'res://game/assets/burger-ingredients/bun-bottom.png'
const CHEESE_PATH: String = 'res://game/assets/burger-ingredients/cheese.png'
const LETTUCE_PATH: String = 'res://game/assets/burger-ingredients/lettuce.png'
const PATTY_PATH: String = 'res://game/assets/burger-ingredients/patty.png'
const PICKLES_PATH: String = 'res://game/assets/burger-ingredients/pickles.png'
const MAYO_PATH: String = 'res://game/assets/burger-ingredients/mayo.png'
const MUSTARD_PATH: String = 'res://game/assets/burger-ingredients/mustard.png'
const KETCHUP_PATH: String = 'res://game/assets/burger-ingredients/ketchup.png'

var default_patience: int = 30.0
var completed_tutroial = false

var score: int = 0
var patience: float = 0.0
var order_completed: int = 0
var current_order: Array = []
var is_paused: bool = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
    reset_game()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
    pass

# Called when changing scene. 'scene_name' is the const scene declared on this Singleton
func change_scene(scene_name: StringName) -> void:
    get_tree().change_scene_to_file(scene_name)


func add_score(points: int) -> void:
    score += points
    score_updated.emit()
    print("Score updated. Current score: %d" % score)

func decrease_patience(amount: float) -> void:
    patience -= amount
    patience_decreased.emit()
    # print("Patience decreased. Current patience: %d" % patience)

func reset_patience() -> void:
    patience = default_patience

func reset_game() -> void:
    score = 0
    order_completed = 0
    current_order = []
    reset_patience()
    Input.set_custom_mouse_cursor(null)

func pause_game() -> void:
    is_paused = true
    game_paused.emit()

func resume_game() -> void:
    is_paused = false
    game_resumed.emit()

# Quitting game
func quit_game() -> void:
    if OS.has_feature("web"):
        change_scene(Global.TITLE_SCENE)
    else:
        get_tree().quit()