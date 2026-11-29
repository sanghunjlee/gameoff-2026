extends Control


@onready var anim_player: AnimationPlayer = $AnimationPlayer

func _ready():
    if anim_player != null:
        anim_player.play("on_load")
        await anim_player.animation_finished

        anim_player.play("idle")
