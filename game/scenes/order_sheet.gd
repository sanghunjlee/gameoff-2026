extends Control

@onready var order_guide_screen: CanvasLayer = %OrderGuide

func _ready():
    order_guide_screen.visible = false


func _on_close_button_pressed():
    order_guide_screen.visible = false
    Global.resume_game()

func _on_info_button_pressed():
    order_guide_screen.visible = true
    Global.pause_game()


func _on_color_rect_gui_input(event: InputEvent):
    if order_guide_screen.visible and \
    event is InputEventMouseButton and \
    (event as InputEventMouseButton).button_index == MouseButton.MOUSE_BUTTON_LEFT and \
    (event as InputEventMouseButton).pressed:
        order_guide_screen.visible = false
        Global.resume_game()

