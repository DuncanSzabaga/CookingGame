extends Node3D
@export var customer_scene: PackedScene
@onready var spawnPoint = $spawnPoint
@onready var waitTime = $waitTime
@onready var windowPoint = $customerWindowPoint
@onready var finishedPoint = $customerFinishedPoint
@onready var waitingArea = $customerWaitingArea
@onready var dayTimer = $dayTimer
@onready var dayClock = $clockCanvas/dayClock
@onready var scoreLabel = $clockCanvas/scoreLabel

var customersAtWindow1 = 0
var customersAtWindow2 = 0

var window1Line: Array[Customer] = []
var window2Line: Array[Customer] = []

# Each customer stands 2 units farther from the other.
var posAdj: Vector3 = Vector3(0, 0, -1.5)

var activeOrders = []

func _ready() -> void:
	waitTime.timeout.connect(spawnCustomer)
	dayTimer.timeout.connect(endDay) 
	spawnCustomer() 

func _process(_delta: float) -> void:
	var secondsLeft = int(dayTimer.time_left)
	@warning_ignore("integer_division")
	var minutes = secondsLeft / 60
	var seconds = secondsLeft % 60
	dayClock.text = "Time left: " + str(minutes) + ":" + str(seconds)
	scoreLabel.text = "Score: " + str(DayScore.current_day_score) + "/" + str (DayScore.day_perfect_score)
	
func endDay():
	waitTime.stop()
	
func spawnCustomer():
	print("spawing customer")
	var customer = customer_scene.instantiate()
	add_child(customer)
	customer.global_position = spawnPoint.global_position
	customer.orderTaken.connect(orderTaken)
	customer.orderCompleted.connect(orderCompleted)

	window1Line.append(customer)
	update_lines()

func orderTaken(customer):
	print("order taken")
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
