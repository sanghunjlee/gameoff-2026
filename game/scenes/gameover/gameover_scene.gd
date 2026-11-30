extends Control

@onready var score_value_label: Label = %ScoreValue
@onready var timestamp_label: Label = %TimestampLabel

func _ready():
    var ts = Time.get_unix_time_from_system()
    timestamp_label.text = str(int(ts))

    var tween = create_tween()
    tween.set_trans(Tween.TRANS_EXPO).set_ease(Tween.EASE_OUT)
    tween.tween_method(func(v: int): score_value_label.text = str(v), 0, Global.score, 1.5)


func _on_quit_button_pressed():
    Global.quit_game()

func _on_restart_button_pressed():
    Global.change_scene(Global.MAIN_SCENE)
    Global.reset_game()
