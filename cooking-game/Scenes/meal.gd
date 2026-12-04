extends Node3D
class_name Meal

var food_array = []

const menuList = [
	{"name": "Plain Burger", "order": [Food.FOOD_TYPES.BUN, Food.FOOD_TYPES.COOKED_PATTY, Food.FOOD_TYPES.BUN]},
	{"name": "Burger with lettuce", "order": [Food.FOOD_TYPES.BUN, Food.FOOD_TYPES.COOKED_PATTY, Food.FOOD_TYPES.LETTUCE, Food.FOOD_TYPES.BUN]},
	{"name": "Burger with tomato", "order": [Food.FOOD_TYPES.BUN, Food.FOOD_TYPES.COOKED_PATTY, Food.FOOD_TYPES.TOMATO, Food.FOOD_TYPES.BUN]},
	{"name": "Burger with onion", "order": [Food.FOOD_TYPES.BUN, Food.FOOD_TYPES.COOKED_PATTY, Food.FOOD_TYPES.ONION, Food.FOOD_TYPES.BUN]},
	{"name": "Burger with lettuce and tomato", "order": [Food.FOOD_TYPES.BUN, Food.FOOD_TYPES.COOKED_PATTY, Food.FOOD_TYPES.LETTUCE, Food.FOOD_TYPES.TOMATO, Food.FOOD_TYPES.BUN]},
	{"name": "Burger with lettuce and onion", "order": [Food.FOOD_TYPES.BUN, Food.FOOD_TYPES.COOKED_PATTY, Food.FOOD_TYPES.LETTUCE, Food.FOOD_TYPES.ONION, Food.FOOD_TYPES.BUN]},
	{"name": "Burger with tomato and onion", "order": [Food.FOOD_TYPES.BUN, Food.FOOD_TYPES.COOKED_PATTY, Food.FOOD_TYPES.TOMATO, Food.FOOD_TYPES.ONION, Food.FOOD_TYPES.BUN]},
	{"name": "Burger with lettuce, tomato, and onion", "order": [Food.FOOD_TYPES.BUN, Food.FOOD_TYPES.COOKED_PATTY, Food.FOOD_TYPES.LETTUCE, Food.FOOD_TYPES.TOMATO, Food.FOOD_TYPES.ONION, Food.FOOD_TYPES.BUN]},
	{"name": "Cheeseburger", "order": [Food.FOOD_TYPES.BUN, Food.FOOD_TYPES.COOKED_PATTY, Food.FOOD_TYPES.CHEESE, Food.FOOD_TYPES.BUN]},
	{"name": "Cheeseburger with lettuce", "order": [Food.FOOD_TYPES.BUN, Food.FOOD_TYPES.COOKED_PATTY, Food.FOOD_TYPES.CHEESE, Food.FOOD_TYPES.LETTUCE, Food.FOOD_TYPES.BUN]},
	{"name": "Cheeseburger with tomato", "order": [Food.FOOD_TYPES.BUN, Food.FOOD_TYPES.COOKED_PATTY, Food.FOOD_TYPES.CHEESE, Food.FOOD_TYPES.TOMATO, Food.FOOD_TYPES.BUN]},
	{"name": "Cheeseburger with onion", "order": [Food.FOOD_TYPES.BUN, Food.FOOD_TYPES.COOKED_PATTY, Food.FOOD_TYPES.CHEESE, Food.FOOD_TYPES.ONION, Food.FOOD_TYPES.BUN]},
	{"name": "Cheeseburger with lettuce and tomato", "order": [Food.FOOD_TYPES.BUN, Food.FOOD_TYPES.COOKED_PATTY, Food.FOOD_TYPES.CHEESE, Food.FOOD_TYPES.LETTUCE, Food.FOOD_TYPES.TOMATO, Food.FOOD_TYPES.BUN]},
	{"name": "Cheeseburger with lettuce and onion", "order": [Food.FOOD_TYPES.BUN, Food.FOOD_TYPES.COOKED_PATTY, Food.FOOD_TYPES.CHEESE, Food.FOOD_TYPES.LETTUCE, Food.FOOD_TYPES.ONION, Food.FOOD_TYPES.BUN]},
	{"name": "Cheeseburger with tomato and onion", "order": [Food.FOOD_TYPES.BUN, Food.FOOD_TYPES.COOKED_PATTY, Food.FOOD_TYPES.CHEESE, Food.FOOD_TYPES.TOMATO, Food.FOOD_TYPES.ONION, Food.FOOD_TYPES.BUN]},
	{"name": "Cheeseburger with lettuce, tomato, and onion", "order": [Food.FOOD_TYPES.BUN, Food.FOOD_TYPES.COOKED_PATTY, Food.FOOD_TYPES.CHEESE, Food.FOOD_TYPES.LETTUCE, Food.FOOD_TYPES.TOMATO, Food.FOOD_TYPES.ONION, Food.FOOD_TYPES.BUN]},
	{"name": "Patty only", "order": [Food.FOOD_TYPES.COOKED_PATTY]},
	{"name": "Salad", "order": [Food.FOOD_TYPES.LETTUCE, Food.FOOD_TYPES.TOMATO]}
]

func add_food_to_array(food_item):
	food_item.get_parent().remove_child(food_item)
	add_child(food_item)
	#food_item.set_script(load("uid://cobbi14glbu2w"))
	food_item.global_position = global_position
	food_item.rotation = rotation
	food_item.position.y += 0.75
	food_item.remove_from_group("Food")
	food_array.append(food_item.food_type)

func grade(order: Array):
	print("you submitted ", food_array)
	print("order was ", order)
	if food_array.size() == 0:
		DayScore.day_perfect_score += 100
		print("empty meal submitted, score = 0")
	else:
		var score = 0.0
		var perfect_score = 0
		var meal_check = food_array.duplicate()
		var loop_counter = 0
		
		for food in order:
			perfect_score += 3
			if meal_check.has(food): #If the food is on the plate
				score += 3
				meal_check.erase(food)
				print("meal has ", food, ", +3. Score is ", score)
			else: #If the food is not on the plate
				print("meal does not have ", food, ", -2. Score is ", score)
				score -= 2
		for food in meal_check: # If food is on the plate that shouldn't be
			print(food, " should not be here, -3. Score is ", score)
			score -= 3
		
		#if food_array.size() == order.size():
			#for food in order:
				#perfect_score += 10
				#if food_array[loop_counter] == order[loop_counter]:
					#print("scored loop counter")
					#score += 10
				#else:
					#score -= 9
					#print("scored loop counter")
				#loop_counter += 1
		#else: #If the meal size is different from the order size
		if order == [Food.FOOD_TYPES.COOKED_PATTY] or order == [Food.FOOD_TYPES.LETTUCE, Food.FOOD_TYPES.TOMATO]:
			print("order is patty or salad. Score is ", score)
		else:
			# check if bun is first and last
			if food_array[0] != 0:
				print("missing bottom bun, -3. Score is ", score)
				score -= 3
			if food_array[food_array.size()-1] != 0:
				score -= 3
				print("missing top bun, -3. Score is ", score)
				
		if not food_array.has(3) and order != [Food.FOOD_TYPES.LETTUCE, Food.FOOD_TYPES.TOMATO]: 
			# check if the meal has no patty, except salads
			print("patty missing, -5. Score is ", score)
			score -= 5
		print("perfect score was ", perfect_score)
		print("you scored ", score)
		score = ceil(((max(0, score)) / perfect_score) * 100)
		DayScore.current_day_score += score
		DayScore.day_perfect_score += 100
		DayScore.total_score += score
		SfxManager.global_play_sound(preload("uid://dyqym6xt8c1yp"), -20.0)
		print("current day score ", DayScore.current_day_score)
		print("total score ", DayScore.total_score)
