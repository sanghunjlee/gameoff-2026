extends VBoxContainer

# Stores the path for image assets for each burger ingredient

const  TOP_BUN_PATH: String = 'res://game/assets/burger-drawings/bun-top.png'
const BOTTOM_BUN_PATH: String = 'res://game/assets/burger-drawings/bun-bottom.png'
const CHEESE_PATH: String = 'res://game/assets/burger-drawings/chhees.png'
const LETTUCE_PATH: String = 'res://game/assets/burger-drawings/lettuce.png'
const PATTY_PATH: String = 'res://game/assets/burger-drawings/patty.png'
const PICKLES_PATH: String = 'res://game/assets/burger-drawings/pickles.png'
const MAYO_PATH: String = 'res://game/assets/burger-drawings/maayo.png'
const MUSTARD_PATH: String = 'res://game/assets/burger-drawings/mustard.png'
const KETCHUP_PATH: String = 'res://game/assets/burger-drawings/ketchup.png'

@onready var ingredient_one: TextureRect = %Ingredient1
@onready var ingredient_two: TextureRect = %Ingredient2
@onready var ingredient_three: TextureRect = %Ingredient3
@onready var ingredient_four: TextureRect = %Ingredient4
@onready var ingredient_five: TextureRect = %Ingredient5
@onready var ingredient_six: TextureRect = %Ingredient6

var ingredient_number: int = 1
var order: Array = []

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
    reset_order()
    Global.new_order.connect(_on_order_generated)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
    pass

func reset_order() -> void:
    order = []
    ingredient_one.texture = null
    ingredient_two.texture = null
    ingredient_three.texture = null
    ingredient_four.texture = null
    ingredient_five.texture = null
    ingredient_six.texture = null

func show_all() -> void:
    ingredient_one.visible = true
    ingredient_two.visible = true
    ingredient_three.visible = true
    ingredient_four.visible = true
    ingredient_five.visible = true
    ingredient_six.visible = true

# Function to generate and display a random order for the customer
func _on_order_generated() -> void:
    reset_order()
    var num_items: int = randi() % 6 + 1 # Up to Six Ingredients, Between 1 and 6 items
    var possible_items: Array = ["top_bun", "bottom_bun", "pickle", "patty", "lettuce", "cheese", "mayo", "mustard", "ketchup"]
    var order_texture: Texture2D = null

    for i in range(num_items):
        var item: String = possible_items[randi() % possible_items.size()]
        var path: String = choose_path(item)
        order_texture = load(path)
        match i:
            0:
                ingredient_one.texture = order_texture
            1:
                ingredient_two.texture = order_texture
            2:
                ingredient_three.texture = order_texture
            3:
                ingredient_four.texture = order_texture
            4:
                ingredient_five.texture = order_texture
            5:
                ingredient_six.texture = order_texture
            _:
                pass
                print('Exceed order array limit')
        order.append(item)
    
    print("Customer ordered: ", order)
    Global.current_order = order


func choose_path(item: String) -> String:
    match item:
        'top_bun':
            return TOP_BUN_PATH
        'bottom_bun':
            return BOTTOM_BUN_PATH
        'pickle':
            return PICKLES_PATH
        'patty':
            return PATTY_PATH
        'lettuce':
            return LETTUCE_PATH
        'cheese':
            return CHEESE_PATH
        'mayo':
            return MAYO_PATH
        'mustard':
            return MUSTARD_PATH
        'ketchup':
            return KETCHUP_PATH
        _:
            return ''
            print('No matching path found.')
