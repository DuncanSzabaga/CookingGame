extends Node3D
@export var customer_scene: PackedScene
@onready var spawnPoint = $spawnPoint
@onready var waitTime: Timer = $waitTime
@onready var windowPoint = $customerWindowPoint
@onready var finishedPoint = $customerFinishedPoint
@onready var waitingArea = $customerWaitingArea
@onready var dayTimer = $dayTimer
@onready var dayClock = $clockCanvas/dayClock
@onready var scoreLabel = $clockCanvas/scoreLabel
@onready var dayLabel = $clockCanvas/dayLabel

signal dayOver

var customersAtWindow1 = 0
var customersAtWindow2 = 0

var window1Line: Array[Customer] = []
var window2Line: Array[Customer] = []

# Each customer stands 2 units farther from the other.
var posAdj: Vector3 = Vector3(0, 0, -1.5)

var activeOrders = []

var customerCount = 0
var foodCount = 0

func _ready() -> void:
	print("current day: ", DayScore.current_day)
	print("customer count: ", DayScore.num_customers)
	waitTime.timeout.connect(spawnCustomer)
	dayTimer.timeout.connect(endDay)
	if DayScore.endless:
		dayTimer.start(waitTime.wait_time * DayScore.num_customers + 60)
	spawnCustomer()

func _process(_delta: float) -> void:
	var secondsLeft = int(dayTimer.time_left)
	@warning_ignore("integer_division")
	var minutes = secondsLeft / 60
	var seconds = secondsLeft % 60
	if seconds < 10:
		dayClock.text = "Time left: " + str(minutes) + ":0" + str(seconds)
	else:
		dayClock.text = "Time left: " + str(minutes) + ":" + str(seconds)
	if DayScore.endless:
		dayLabel.text = "Day " + str(DayScore.current_day)
	else:
		dayLabel.text = "Day " + str(DayScore.current_day) + "/" + str(DayScore.customers_per_level.size())
	scoreLabel.text = "Score: " + str(DayScore.current_day_score) + "/" + str (DayScore.day_perfect_score)
	if customerCount >= DayScore.num_customers and customersAtWindow1 == 0 and customersAtWindow2 == 0:
		DayScore.tutorial_active = false
		await get_tree().create_timer(5.0, false).timeout
		endDay()
	
func endDay():
	waitTime.stop()
	dayOver.emit()
	DayScore.calculate_end_day_score()
	if DayScore.current_day == 8 and not DayScore.endless and DayScore.end_day_score > 75:
		get_tree().change_scene_to_file("res://Scenes/final_screen.tscn")
	else:
		get_tree().change_scene_to_file("res://Scenes/level_complete_screen.tscn")
	
func spawnCustomer():
	if customerCount < DayScore.num_customers:
		customerCount += 1
		print("spawing customer ", customerCount)
		var customer = customer_scene.instantiate()
		add_child(customer)
		customer.global_position = spawnPoint.global_position
		# randomize customer spawn position
		customer.global_position.x += randf_range(-8.0, 8.0)
		customer.global_position.z += randf_range(-3.0, 3.0)
		customer.orderTaken.connect(orderTaken)
		customer.orderCompleted.connect(orderCompleted)

		window1Line.append(customer)
		update_lines()
		print("customers walking")
		print("current customer count: ", customerCount)
		print("customer limit: ", DayScore.num_customers)
		print("customers at window 1: ", customersAtWindow1)
		print("customers at window 2: ", customersAtWindow2)

func orderTaken(customer):
	print("order taken")
	DayScore.first_order_taken = true
	activeOrders.append(customer)
	await get_tree().create_timer(5.0, false).timeout

	# Move customer from ordering line to waiting line
	if window1Line.has(customer):
		window1Line.erase(customer)
		window2Line.append(customer)
		update_lines()

	print("curent orders: ", activeOrders.size())
	for c in activeOrders:
		print(c.menuItem["name"], ": ", c.order)
		
func orderCompleted(customer):
	print("order completed")
	window1Line.erase(customer)
	window2Line.erase(customer)
	customer.walkTo(finishedPoint.global_position)
	update_lines()

func update_lines():
	customersAtWindow1 = window1Line.size()
	customersAtWindow2 = window2Line.size()
	for customer in window1Line:
		walk(customer)
	for customer in window2Line:
		walk(customer)

func walk(customer):
	var line_index = window1Line.find(customer)
	if line_index != -1:
		customer.walkTo(windowPoint.global_position + posAdj * line_index)
		return
	line_index = window2Line.find(customer)
	if line_index != -1:
		customer.walkTo(waitingArea.global_position + posAdj * line_index)
