extends Node

signal score_updated
signal new_order
signal game_paused
signal game_resumed

const TITLE_SCENE: StringName = &"uid://buygd0g5uuhvw"
const MAIN_SCENE: StringName = &"uid://bdhposm1k8t6u"
const GAMEOVER_SCENE: StringName = &"uid://dk7rnnaia45av"

var TOP_BUN_PATH: String = 'res://game/assets/burger-drawings/bun-top.png'
var BOTTOM_BUN_PATH: String = 'res://game/assets/burger-drawings/bun-bottom.png'
var CHEESE_PATH: String = 'res://game/assets/burger-drawings/chhees.png'
var LETTUCE_PATH: String = 'res://game/assets/burger-drawings/lettuce (2).png'
var PATTY_PATH: String = 'res://game/assets/burger-drawings/patty.png'
var PICKLES_PATH: String = 'res://game/assets/burger-drawings/pickles.png'
var MAYO_PATH: String = 'res://game/assets/burger-drawings/maayo.png'
var MUSTARD_PATH: String = 'res://game/assets/burger-drawings/mustard.png'
var KETCHUP_PATH: String = 'res://game/assets/burger-drawings/ketchup.png'

var default_patience: int = 30.0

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
    # print("Patience decreased. Current patience: %d" % patience)

func reset_patience() -> void:
    patience = default_patience

func reset_game() -> void:
    score = 0
    order_completed = 0
    current_order = []
    reset_patience()

func pause_game() -> void:
    is_paused = true
    game_paused.emit()

func resume_game() -> void:
    is_paused = false
    game_resumed.emit()

# Quitting game
func quit_game() -> void:
    get_tree().quit()