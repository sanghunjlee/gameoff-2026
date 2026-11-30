class_name TimerClock extends PanelContainer

@export var time_left: float = 0:
    set(value):
        time_left = value
        update_labels()

@onready var minutes_label: Label = %MinsLabel
@onready var seconds_label: Label = %SecsLabel
@onready var anim_player: AnimationPlayer = $AnimationPlayer


func _ready():
    update_labels()
    anim_player.play("RESET")

func _process(delta):
    var alert_threshold: float = Global.default_patience / 5.0
    if time_left <= 0:
        if !anim_player.is_playing():
            anim_player.play("done")
    elif time_left > 0 and time_left <= alert_threshold:
        if !anim_player.is_playing():
            anim_player.play("alert")
        anim_player.speed_scale = 1.5 if time_left <= alert_threshold / 2 else 1.0
    else:
        if anim_player.is_playing():
            anim_player.stop()
        anim_player.play("RESET")

func update_labels():
    if minutes_label and seconds_label:
        minutes_label.text = "%02d" % floori(time_left / 60)
        seconds_label.text = "%02d" % (ceili(time_left) % 60)
