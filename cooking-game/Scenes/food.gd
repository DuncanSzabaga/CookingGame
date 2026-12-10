extends Node3D
class_name Food

enum FOOD_TYPES {
	BUN,
	RAW_PATTY,
	UNDERCOOKED_PATTY,
	COOKED_PATTY,
	BURNT_PATTY,
	CHEESE,
	LETTUCE,
	ONION,
	TOMATO,
	TOP_BUN
}

@export var food_type: FOOD_TYPES = FOOD_TYPES.BUN

var food_mesh_array = [
	preload("uid://1gvjffjhs2cw"), # bottom bun
	preload("uid://btd4ch81c2s61"), # raw patty
	preload("uid://btd4ch81c2s61"), # undercooked patty
	preload("uid://btd4ch81c2s61"), # cooked patty
	preload("uid://btd4ch81c2s61"), # burnt patty
	preload("uid://ca61eex70mmb3"), # cheese
	preload("uid://hdovghbj153q"), # lettuce
	preload("uid://drvbreo0406kh"), # onion
	preload("uid://dgesi87fyjwbo"), # tomato
	preload("uid://b5oyv0geqfqmc") # top bun
	
]

var cooking_timer = 0.0
var wait_timer = 0.0
var is_cooking: bool = false

func _ready() -> void:
	$FoodItem.mesh = food_mesh_array[food_type]
	
func _process(delta: float) -> void:
	if is_cooking:
		if food_type == 1:
			DayScore.first_patty_cooking = true
		cooking_timer += delta
		if cooking_timer >= 7.5:
			cooking_timer = 0.0
			if food_type >= 1 and food_type < 4: # patty types
				food_type += 1
				update_food()
			else:
				queue_free()
	else:
		if food_type == FOOD_TYPES.COOKED_PATTY and is_in_group("Food"):
			wait_timer += delta
			if wait_timer >= 10:
				queue_free()

func update_food():
	$FoodItem.mesh = food_mesh_array[food_type]
