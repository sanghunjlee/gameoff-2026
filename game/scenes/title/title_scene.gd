extends Control

@onready var server_label: Label = %ServerLabel
@onready var start_button: Button = %StartButton
@onready var quit_button: Button = %QuitButton
@onready var anim_player: AnimationPlayer = $AnimationPlayer

func _ready():
    if OS.has_feature("web"):
        quit_button.queue_free()
    
    start_button.disabled = true
    
    if !OS.has_feature("web"):
        quit_button.disabled = true
    
    update_server_label()

    if anim_player != null:
        anim_player.play("on_load")
        await anim_player.animation_finished

        start_button.disabled = false
        if !OS.has_feature("web"):
            quit_button.disabled = false
        
        anim_player.play("idle")

func update_server_label():
    var devs: Array[String] = ["sock", "soap", "kyo", "tim"]
    var server: String = devs.pick_random()

    server_label.text = "Server: %s" % server.to_upper()

func _on_start_button_pressed():
    Global.change_scene(Global.MAIN_SCENE)

func _on_quit_button_pressed():
    Global.quit_game()
