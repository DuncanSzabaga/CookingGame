extends Node

var current_day: int = 1
var num_customers: int = 2
var current_day_score = 0.0
var day_perfect_score = 0.0
var end_day_score = 0.0
var total_score = 0.0

var tutorial_active = true
var endless = false
var first_order_taken = false
var first_patty_cooking = false
var order_submitted = false
var food_placed = false

var customers_per_level = [2, 4, 6, 7, 9, 11, 14, 18]

func calculate_end_day_score():
	end_day_score = current_day_score/num_customers

func next_day():
	if current_day < 8:	# levels cap at 8
		current_day += 1
		num_customers = customers_per_level[current_day-1]
	elif endless:
		current_day += 1
		num_customers += 2
	current_day_score = 0.0
	day_perfect_score = 0.0

func reset_day():
	current_day_score = 0.0
	day_perfect_score = 0.0
	order_submitted = false
	first_patty_cooking = false
	first_order_taken = false
	food_placed = false
