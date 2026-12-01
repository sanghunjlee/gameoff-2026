extends Control

@onready var this_note: PanelContainer = %Note
@onready var demo_patty: TextureRect = %DemoPatty

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
    if !Global.completed_tutroial:
        visible = true
    else:
        visible = false
    demo_patty.visible = false


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
    pass

func _on_finish_button_pressed() -> void:
    visible = false
    Global.completed_tutroial = true
    Global.new_customer.emit()

func _on_demo_ingredient_pressed() -> void:
    Input.set_custom_mouse_cursor(load(Global.PATTY_PATH))

func _on_trash_button_pressed() -> void:
    Input.set_custom_mouse_cursor(load(''))
    demo_patty.visible = false

func _on_board_button_pressed() -> void:
    demo_patty.visible = true
    Input.set_custom_mouse_cursor(load(''))
