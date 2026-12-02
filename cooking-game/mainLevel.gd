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
	var customer = customer_scene.instantiate()
	add_child(customer)
	customer.global_position = spawnPoint.global_position
	customer.orderTaken.connect(orderTaken)
	customer.orderCompleted.connect(orderCompleted)
	customer.walkTo(windowPoint.global_position)

func orderTaken(customer):
	print("order taken")
	activeOrders.append(customer)
	await get_tree().create_timer(5.0, false).timeout
	customer.walkTo(waitingArea.global_position)
	print("curent orders: ", activeOrders.size())
	for c in activeOrders:
		print(c.menuItem["name"], ": ", c.order)
		
func orderCompleted(customer):
	print("order completed")
	customer.walkTo(finishedPoint.global_position)
