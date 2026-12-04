extends CharacterBody3D

var walk_speed := 8.0
var acceleration_speed := 10.0
var heldObject: Object 
var _dir := Vector3.ZERO

@onready var camera = $CameraHolder
@onready var raycast = camera.get_node("Camera3D/RayCast3D")
@onready var holdPosition = camera.get_node("Camera3D/HoldPoint")
@onready var interactPrompt = get_node("../CanvasLayer/interactPrompt")
@onready var cross_hair: Label = $"../CanvasLayer/crossHair"

func _ready():
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	cross_hair.visible = true

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("escape"):
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
		cross_hair.visible = false
		interactPrompt.visible = false
		return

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
					heldObject.queue_free()
					heldObject = null
					return

			heldObject.freeze = false
			if raycast.get_collider():
				var meal_target = raycast.get_collider()
				if not meal_target is Meal and not meal_target.get_parent() is Meal:
					# placing food off of the plate
					heldObject.collision_mask = 1
					heldObject = null
					return
				if meal_target is Food:
					# placing food on plate and on top of existing food
					meal_target = meal_target.get_parent()
					print("meal_target is Food")
				meal_target.add_food_to_array(heldObject)
				print(meal_target.food_array)
			heldObject.collision_mask = 1
			heldObject = null
		else:
			if raycast.get_collider():
				heldObject = raycast.get_collider()
				#print(heldObject.get_parent())
				if heldObject.is_in_group("Food"):
					heldObject.freeze = true
					heldObject.collision_mask = 0
				elif heldObject.is_in_group("FoodBox"):
					var foodbox_type = heldObject.food_type
					var food = preload("uid://bbsel1d30850u").instantiate()
					food.food_type = foodbox_type
					food.update_food()
					get_tree().current_scene.add_child(food)
					heldObject = food
					heldObject.freeze = true
					heldObject.collision_mask = 0
				elif heldObject.is_in_group("Plates"):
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

	# setting up how it grades the meal (only for testing)
	#if event.is_action_pressed("grade"): # the G key (thought g --> grade)
		#var target = raycast.get_collider()
		#if target:
			#if target is Food:
				#print("target is food")
				#target = target.get_parent()
			#if target is Meal:
				#print("target is meal")
				# grade bun.patty,bun
				#var test_order = [Food.FOOD_TYPES.BUN, Food.FOOD_TYPES.COOKED_PATTY, Food.FOOD_TYPES.BUN]
				#target.grade(test_order)

	if event.is_action_pressed("interact"):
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
		heldObject.global_position = holdPosition.global_position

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

	move_and_slide()
