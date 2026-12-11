extends CharacterBody3D
class_name Customer
@onready var letter_display_timer_2: Timer = $LetterDisplayTimer2
@onready var label: Label3D = $Label3D
@onready var body_mesh: MeshInstance3D = $Model/GeneralSkeleton/HumanM_BodyMesh
@onready var animation_player: AnimationPlayer = $Model/AnimationPlayer
@onready var model: Node3D = $Model
@onready var wait_timer: Label3D = $TimerDisplay


var menuItem
var order = []
var speed = 3
var targetPos: Vector3
var hasTarget = false
var orderWasTaken = false
var orderWasCompleted = false
var orderShown = false
var material = StandardMaterial3D.new()
var color: Color = Color.WHITE

var letter_time = 0.03
var space_time = 0.06
var punctuation_time = 0.2
var text = ""
var letter_index = 0
var is_talking = false

var waiting_time = 15
var leaving = false

signal orderTaken(customer)
signal orderCompleted(customer)
signal finished_displaying()

func _ready() -> void:
	animation_player.play("HumanM_Walk01_Forward")
	label.visible = false
	label.text = ""
	label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	label.width = 750.0
	
	# set customer color
	color = Colors.get_color()
	material.albedo_color = color
	body_mesh.material_override = material
	
	# set customer order
	menuItem = Meal.get_order()
	order = menuItem["order"]
	text = OrderTexts.get_order_text(menuItem["name"])
	
	if DayScore.current_day > 4:
		waiting_time = 10.0
	
func interact():
	if not hasTarget:
		if not orderShown:
			wait_timer.text = ""
			orderShown = true
			orderWasTaken = true
			orderTaken.emit(self)
			display_text(text)
			_hide_dialogue_after_delay()
		elif get_tree().current_scene.get_node_or_null("Meal") != null and not is_talking:
			Colors.release_color(color)
			orderWasCompleted = true
			orderCompleted.emit(self)
			get_tree().current_scene.get_node_or_null("Meal").grade(order)
			get_tree().current_scene.get_node_or_null("Meal").queue_free()
			print("orderCompleted")

func walkTo(pos: Vector3):
	animation_player.play("HumanM_Walk01_Forward")
	targetPos = pos
	hasTarget = true
	
func _process(delta: float) -> void:
	if not hasTarget and get_parent().get_node("PlayerTest").get_node("Player").doing_tutorial == false and get_parent().window1Line.find(self) == 0 and not orderWasTaken:
		if leaving:
			pass
		else:
			waiting_time -= delta
			wait_timer.text = str(snapped(waiting_time, 0.01))	
			if waiting_time <= 0:
				wait_timer.text = ""
				leaving = true
				DayScore.day_perfect_score += 100
				print("leaving")
				Colors.release_color(color)
				var leave_pos = position
				leave_pos.x -= 5
				get_parent().window1Line.erase(self)
				get_parent().update_lines()
				walkTo(leave_pos)
				await get_tree().create_timer(4.0, false).timeout
				queue_free()
	
func _physics_process(delta: float) -> void:
	if hasTarget:
		var direction = targetPos - global_position
		direction.y = 0

		# standing still
		if direction.length() < 0.2:
			hasTarget = false
			velocity.x = 0
			velocity.z = 0
			animation_player.play("HumanM_Idle01")

			# face positive z when idle
			model.look_at(
				model.global_position + Vector3.BACK,
				Vector3.UP,
				true
			)
		else:
			direction = direction.normalized()
			velocity.x = direction.x * speed
			velocity.z = direction.z * speed

			# Face the direction of movement.
			model.look_at(
				model.global_position + direction,
				Vector3.UP,
				true
			)

	move_and_slide()


# -------------- Dialogue stuff ---------------------

func display_text(text_to_display: String):
	animation_player.play("HumanM_Talk01")
	is_talking = true
	letter_display_timer_2.stop()

	text = text_to_display
	letter_index = 0
	label.text = ""

	letter_display_timer_2.one_shot = true
	if not letter_display_timer_2.timeout.is_connected(_on_letter_display_timer_2_timeout):
		letter_display_timer_2.timeout.connect(_on_letter_display_timer_2_timeout)

	label.visible = true
	_display_letter()


func _display_letter():
	if letter_index >= text.length():
		finished_displaying.emit()
		return

	var current_letter = text[letter_index]
	label.text += current_letter
	letter_index += 1

	if letter_index >= text.length():
		finished_displaying.emit()
		return

	match current_letter:
		"!", ".", ",", "?":
			letter_display_timer_2.start(punctuation_time)
		" ":
			letter_display_timer_2.start(space_time)
		_:
			letter_display_timer_2.start(letter_time)


func _hide_dialogue_after_delay():
	await get_tree().create_timer(5.0, false).timeout
	label.visible = false
	is_talking = false


func _on_letter_display_timer_2_timeout() -> void:
	_display_letter()
