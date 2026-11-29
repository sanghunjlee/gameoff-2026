extends Control

enum ItemType {
    TOP_BUN,
    BOTTOM_BUN,
    CHEESE,
    LETTUCE,
    PATTY,
    PICKLE,
    KETCHUP,
    MUSTARD,
    MAYO,
}

@onready var top_bun: TextureRect = $TopBun
@onready var bottom_bun: TextureRect = $BottomBun
@onready var cheese: TextureRect = $Cheese
@onready var lettuce: TextureRect = $Lettuce
@onready var patty: TextureRect = $Patty
@onready var pickle: TextureRect = $Pickle
@onready var ketchup: TextureRect = $Ketchup
@onready var mustard: TextureRect = $Mustard
@onready var mayo: TextureRect = $Mayo

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
    hide_all_items()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
    pass

func hide_all_items() -> void:
    top_bun.visible = false
    bottom_bun.visible = false
    cheese.visible = false
    lettuce.visible = false
    patty.visible = false
    pickle.visible = false
    ketchup.visible = false
    mustard.visible = false
    mayo.visible = false

func show_ingredient(current_item: String) -> void:
    hide_all_items()
    match current_item:
        "top_bun":
            top_bun.visible = true
        "bottom_bun":
            bottom_bun.visible = true
        "cheese":
            cheese.visible = true
        "lettuce":
            lettuce.visible = true
        "patty":
            patty.visible = true
        "pickle":
            pickle.visible = true
        "ketchup":
            ketchup.visible = true
        "mustard":
            mustard.visible = true
        "mayo":
            mayo.visible = true
        _:
            pass
            
