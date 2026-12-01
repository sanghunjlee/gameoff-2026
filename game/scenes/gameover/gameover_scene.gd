extends Control

@onready var score_value_label: Label = %ScoreValue
@onready var timestamp_label: Label = %TimestampLabel
@onready var anim_player: AnimationPlayer = $AnimationPlayer

func _ready():
    var ts = Time.get_unix_time_from_system()
    timestamp_label.text = str(int(ts))

    await get_tree().create_timer(0.6).timeout
    anim_player.play("on_load")
    await anim_player.animation_finished

    var tween = create_tween()
    tween.set_trans(Tween.TRANS_EXPO).set_ease(Tween.EASE_OUT)
    tween.tween_method(func(v: int): score_value_label.text = str(v), 0, Global.score, 1.5)


func _on_quit_button_pressed():
    Global.quit_game()

func _on_restart_button_pressed():
    Global.change_scene(Global.MAIN_SCENE)
    Global.reset_game()
