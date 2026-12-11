extends CharacterBody3D

var walk_speed := 5.0
var acceleration_speed := 10.0
var heldObject: Object 
var _dir := Vector3.ZERO

var locked = false
var doing_tutorial = false
var plate_taken = false
var foodbox_clicked = false

var top_bun = false

@onready var camera = $CameraHolder
@onready var raycast = camera.get_node("Camera3D/RayCast3D")
@onready var holdPosition = camera.get_node("Camera3D/HoldPoint")
@onready var interactPrompt = get_node("../CanvasLayer/interactPrompt")
@onready var cross_hair: Label = $"../CanvasLayer/crossHair"
@onready var tutorial_text: Label = $"../CanvasLayer/tutorialText"
@onready var skip_label: Label = $"../CanvasLayer/skipLabel"


func _ready():
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	cross_hair.visible = true
	if DayScore.current_day == 1 and DayScore.tutorial_active:
		playTutorial()
	await get_tree().create_timer(10.0, false).timeout
	skip_label.text = ""

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("escape"):
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
		cross_hair.visible = false
		interactPrompt.visible = false
		return
		
	if event.is_action_pressed("skip"):
		skip_label.text = ""
		DayScore.tutorial_active = false
		tutorial_text.text = ""
		locked = false
		doing_tutorial = false

	if Input.mouse_mode != Input.MOUSE_MODE_CAPTURED:
		if event.is_action_pressed("left_click"):
			Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
			cross_hair.visible = true
		return

	if event.is_action_pressed("left_click"):
		if heldObject:
			if raycast.get_collider():
				var target = raycast.get_collider()
				if target.is_in_group("Trash"):
					raycast.remove_exception(heldObject)
					heldObject.queue_free()
					heldObject = null
					get_parent().get_parent().foodCount -= 1
					return
			heldObject.freeze = false
			if raycast.get_collider():
				var meal_target = raycast.get_collider()
				if (not meal_target is Meal and not meal_target.get_parent() is Meal) or heldObject is Can:
					# placing food off of the plate
					raycast.remove_exception(heldObject)
					#heldObject.collision_mask = 2
					heldObject = null
					return
				if meal_target is Food:
					# placing food on plate and on top of existing food
					meal_target = meal_target.get_parent()
					print("meal_target is Food")
				#if heldObject is Can:
					#raycast.remove_exception(heldObject)
					#heldObject = null
					#return
				meal_target.add_food_to_array(heldObject)
				DayScore.food_placed = true
				print(meal_target.food_array)
				get_parent().get_parent().foodCount -= 1
			raycast.remove_exception(heldObject)
			#heldObject.collision_mask = 1
			heldObject = null
			
		else:
			if raycast.get_collider():
				print(raycast.get_collider())
				heldObject = raycast.get_collider()
				if heldObject.is_in_group("Trash"):
					var food_list = get_tree().get_nodes_in_group("Food")
					food_list += get_tree().get_nodes_in_group("Can")
					for food in food_list:
						food.queue_free()
						get_parent().get_parent().foodCount = 0
					heldObject = null
					return
				elif heldObject.is_in_group("Food"):
					heldObject.freeze = true
					#heldObject.collision_mask = 0
					raycast.add_exception(heldObject)
				elif heldObject.is_in_group("Can"):
					heldObject.freeze = true
					#heldObject.collision_mask = 0
					raycast.add_exception(heldObject)
				elif heldObject.is_in_group("FoodBox") and get_parent().get_parent().foodCount < 20:
					foodbox_clicked = true
					var foodbox_type = heldObject.food_type
					print("food box type: ", foodbox_type)
					var food = preload("uid://bbsel1d30850u").instantiate()
					if foodbox_type == 0 and top_bun:  # alternate between bottom and top bun
						food.food_type = 9
						top_bun = false
					elif foodbox_type == 0:
						food.food_type = 0
						top_bun = true
					else:
						food.food_type = foodbox_type
					food.update_food()
					get_tree().current_scene.add_child(food)
					heldObject = food
					heldObject.freeze = true
					get_parent().get_parent().foodCount += 1
					#heldObject.collision_mask = 0
					raycast.add_exception(heldObject)
				elif heldObject.is_in_group("CanDispenser") and get_parent().get_parent().foodCount < 20:
					var can_type = heldObject.can_type
					var can = preload("uid://cb4a5824xt3tx").instantiate()
					can.can_type = can_type
					can.update_can()
					get_tree().current_scene.add_child(can)
					heldObject = can
					heldObject.freeze = true
					get_parent().get_parent().foodCount += 1
					#heldObject.collision_mask = 0
					raycast.add_exception(heldObject)
				elif heldObject.is_in_group("Plates"):
					plate_taken = true
					var check = get_tree().current_scene.get_node_or_null("Meal")
					if check != null:
						check.free()
					var plate = preload("uid://beh5k7nckfs7i").instantiate()
					get_tree().current_scene.add_child(plate)
					plate.position = heldObject.position
					plate.position.x -= 1.5
					heldObject = null
				else:
					heldObject = null

	if event.is_action_pressed("interact") and !locked:
		var lookingAt = raycast.get_collider()
		if lookingAt is Customer and (not lookingAt.orderWasTaken or not lookingAt.orderWasCompleted):
			lookingAt.interact()


func _physics_process(delta: float) -> void:
	if Input.mouse_mode != Input.MOUSE_MODE_CAPTURED:
		velocity = Vector3.ZERO
		interactPrompt.visible = false
		return

	var input := Vector2.ZERO

	if Input.is_action_pressed("up"):
		input.y += 1

	if Input.is_action_pressed("down"):
		input.y -= 1

	if Input.is_action_pressed("right"):
		input.x += 1

	if Input.is_action_pressed("left"):
		input.x -= 1

	input = input.normalized()

	if heldObject:
		raycast.add_exception(heldObject)
		raycast.force_raycast_update()
		var eyes = raycast.global_position
		var hold = holdPosition.global_position + Vector3(0, 0.35, 0)
		var dist = eyes.distance_to(hold)
		if raycast.is_colliding():
			dist = min(dist, eyes.distance_to(raycast.get_collision_point()) - 0.45)
		heldObject.global_position = eyes + (hold - eyes).normalized() * max(dist, 0.3)
	else:
		raycast.clear_exceptions()

	var lookingAt = raycast.get_collider()
	if lookingAt is Customer and not lookingAt.is_talking and not lookingAt.hasTarget:
		if not lookingAt.orderWasTaken:
			# order has not been taken yet
			interactPrompt.text = "[E] to take order"
		elif not lookingAt.orderWasCompleted:
			# order taken, but not completed
			interactPrompt.text = "[E] to give order"
		interactPrompt.visible = true
	else:
		interactPrompt.visible = false

	var basis: Basis = camera.global_transform.basis

	_dir = Vector3.ZERO
	_dir += -basis.z * input.y
	_dir += basis.x * input.x
	_dir = _dir.normalized()

	var target_velocity = _dir * walk_speed
	
	var acc = Vector3(
		velocity.x,
		0,
		velocity.z
	).lerp(
		Vector3(target_velocity.x, 0, target_velocity.z),
		acceleration_speed * delta
	)

	velocity.x = acc.x
	velocity.z = acc.z
	
	if (input.x > 0 or input.y > 0) and $StepSound.playing == false:
		$StepSound.seek(0.0)
		$StepSound.play()
	elif input.x == 0 and input.y == 0 and $StepSound.get_playback_position() >= 0.3:
		$StepSound.stop()
	move_and_slide()
	

func playTutorial():
	locked = true
	doing_tutorial = true
	skip_label.text = "Press 1 to skip tutorial"
	tutorial_text.text = "Welcome to your first day on the job!"
	await get_tree().create_timer(3.0, false).timeout
	if not DayScore.tutorial_active:
		tutorialOff()
		return
		
	tutorial_text.text = "Look, it's your first customer!"
	await get_tree().create_timer(3.0, false).timeout
	if not DayScore.tutorial_active:
		tutorialOff()
		return
		
	tutorial_text.text = "After the tutorial, the customer will leave after a number of seconds."
	await get_tree().create_timer(3.0, false).timeout
	if not DayScore.tutorial_active:
		tutorialOff()
		return
		
	tutorial_text.text = "Make sure to take their order before then!"
	await get_tree().create_timer(3.0, false).timeout
	if not DayScore.tutorial_active:
		tutorialOff()
		return
		
	tutorial_text.text = "Press [E] to take the customer's order. Make sure you remember it!"
	locked = false
	while not DayScore.first_order_taken and DayScore.tutorial_active:
		await get_tree().process_frame
	if not DayScore.tutorial_active:
		tutorialOff()
		return
		
	tutorial_text.text = ""
	await get_tree().create_timer(5.0, false).timeout
	if not DayScore.tutorial_active:
		tutorialOff()
		return
		
	tutorial_text.text = "Great!"
	await get_tree().create_timer(3.0, false).timeout
	if not DayScore.tutorial_active:
		tutorialOff()
		return
		
	tutorial_text.text = "To begin prepping the meal, left click on the stack of plates."
	await get_tree().create_timer(1.0, false).timeout
	if not DayScore.tutorial_active:
		tutorialOff()
		return
		
	while not plate_taken and DayScore.tutorial_active:
		await get_tree().process_frame
	if not DayScore.tutorial_active:
		tutorialOff()
		return
		
	tutorial_text.text = ""
	await get_tree().create_timer(1.0, false).timeout
	if not DayScore.tutorial_active:
		tutorialOff()
		return
		
	tutorial_text.text = "Next, left click on an ingredient box to grab an ingredient."
	await get_tree().create_timer(1.0, false).timeout
	if not DayScore.tutorial_active:
		tutorialOff()
		return
		
	while not foodbox_clicked and DayScore.tutorial_active:
		await get_tree().process_frame
	if not DayScore.tutorial_active:
		tutorialOff()
		return
		
	tutorial_text.text = "Left click the plate while holding food to plate it."
	while not DayScore.food_placed and DayScore.tutorial_active:
		await get_tree().process_frame
	if not DayScore.tutorial_active:
		tutorialOff()
		return
		
	tutorial_text.text = ""
	await get_tree().create_timer(1.0, false).timeout
	if not DayScore.tutorial_active:
		tutorialOff()
		return
		
	tutorial_text.text = "Now grab a patty and place it on the grill to cook it."
	await get_tree().create_timer(3.0, false).timeout
	if not DayScore.tutorial_active:
		tutorialOff()
		return
		
	while not DayScore.first_patty_cooking and DayScore.tutorial_active:
		await get_tree().process_frame
	if not DayScore.tutorial_active:
		tutorialOff()
		return
		
	tutorial_text.text = ""
	await get_tree().create_timer(1.0, false).timeout
	if not DayScore.tutorial_active:
		tutorialOff()
		return
		
	tutorial_text.text = "Wait until the patty is brown and fully cooked before taking it off the grill."
	await get_tree().create_timer(15.0, false).timeout
	if not DayScore.tutorial_active:
		tutorialOff()
		return
		
	tutorial_text.text = ""
	await get_tree().create_timer(1.0, false).timeout
	if not DayScore.tutorial_active:
		tutorialOff()
		return
		
	tutorial_text.text = "Don't leave cooked patties out for too long."
	await get_tree().create_timer(3.0, false).timeout
	if not DayScore.tutorial_active:
		tutorialOff()
		return
		
	tutorial_text.text = ""
	await get_tree().create_timer(3.0, false).timeout
	if not DayScore.tutorial_active:
		tutorialOff()
		return
		
	tutorial_text.text = "Once the burger is fully assembled, press [E] on the customer to give it to them."
	while not DayScore.order_submitted and DayScore.tutorial_active:
		await get_tree().process_frame
	if not DayScore.tutorial_active:
		tutorialOff()
		return
		
	tutorial_text.text = ""
	await get_tree().create_timer(1.0, false).timeout
	if not DayScore.tutorial_active:
		tutorialOff()
		return
		
	tutorial_text.text = "Great job!"
	await get_tree().create_timer(3.0, false).timeout
	if not DayScore.tutorial_active:
		tutorialOff()
		return
		
	tutorial_text.text = "Your score will update in the top right corner."
	await get_tree().create_timer(3.0, false).timeout
	if not DayScore.tutorial_active:
		tutorialOff()
		return
		
	tutorial_text.text = ""
	await get_tree().create_timer(1.0, false).timeout
	if not DayScore.tutorial_active:
		tutorialOff()
		return
		
	tutorial_text.text = "There's also a timer."
	await get_tree().create_timer(3.0, false).timeout
	if not DayScore.tutorial_active:
		tutorialOff()
		return
		
	tutorial_text.text = "Make sure to complete every order before the timer runs out."
	await get_tree().create_timer(3.0, false).timeout
	if not DayScore.tutorial_active:
		tutorialOff()
		return
		
	tutorial_text.text = ""
	await get_tree().create_timer(1.0, false).timeout
	if not DayScore.tutorial_active:
		tutorialOff()
		return
		
	tutorial_text.text = "There is one customer remaining. Good luck!"
	await get_tree().create_timer(3.0, false).timeout
	if not DayScore.tutorial_active:
		tutorialOff()
		return
		
	tutorial_text.text = ""
	tutorialOff()

func tutorialOff():
	tutorial_text.text = ""
	doing_tutorial = false
	locked = false
	plate_taken = false
	foodbox_clicked = false
	DayScore.food_placed = false
	skip_label.text = ""
