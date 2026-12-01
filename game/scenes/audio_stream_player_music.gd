extends AudioStreamPlayer


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
    if !playing:
        play()

    finished.connect(_on_music_finished)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
    pass

func _on_music_finished():
    play()
