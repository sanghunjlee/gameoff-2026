extends Control


@onready var start_button: Button = %StartButton
@onready var quit_button: Button = %QuitButton
@onready var anim_player: AnimationPlayer = $AnimationPlayer

func _ready():
    start_button.disabled = true
    quit_button.disabled = true
    if anim_player != null:
        anim_player.play("on_load")
        await anim_player.animation_finished

        start_button.disabled = false
        quit_button.disabled = false
        
        anim_player.play("idle")

func _on_start_button_pressed():
    Global.change_scene(Global.MAIN_SCENE)

func _on_quit_button_pressed():
    Global.quit_game()