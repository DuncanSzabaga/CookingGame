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
	TOMATO
}

@export var food_type: FOOD_TYPES = FOOD_TYPES.BUN

var food_mesh_array = [
	preload("res://Assets/ingredients/bottom_bun.tres"),
	preload("uid://baxltgrrkusby"),
	preload("uid://rdgc3veay0mb"),
	preload("uid://ctxkdojvek4db"),
	preload("uid://cggjjgtbevsu6"),
	preload("uid://c4yjrg0ktirfu"),
	preload("res://Assets/ingredients/lettuce.tres"),
	preload("res://Assets/ingredients/onion.tres"),
	preload("uid://c5oye16nsxllj")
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
