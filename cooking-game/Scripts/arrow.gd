extends Node3D

var amplitude: float = 0.05
var frequency: float = 0.8

var time: float = 0.0
var start_y: float

@onready var arrow: Node3D = $"."

func _ready() -> void:
	arrow.visible = false
	start_y = position.y
	if DayScore.tutorial_active:
		arrow.visible = true

func _process(delta: float) -> void:
	time += delta
	position.y = start_y + sin(time * frequency * TAU) * amplitude
	if DayScore.food_placed:
		arrow.visible = false
