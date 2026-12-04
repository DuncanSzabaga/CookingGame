extends Control

@onready var background: TextureRect = $Background
@onready var score: Label = $Score
@onready var button: Button = $Button

var passed = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	passed = false
	DayScore.calculate_end_day_score()
	if DayScore.end_day_score > 75:
		background.texture = preload("res://Assets/screens/win-screen-ftf.png")
		passed = true
		button.text = "Next Level"
		SfxManager.global_play_sound(preload("uid://k6cjxnt1wiqh"), -20.0)
	else:
		background.texture = preload("res://Assets/screens/lose-screen-ftf.png")
		passed = false
		button.text = "Retry Level"
		SfxManager.global_play_sound(preload("uid://cfk7ia4acvsde"), -20.0)
	score.text = str(int(DayScore.end_day_score)) + "%"

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_button_pressed() -> void:
	if passed:
		DayScore.next_day()
	else:
		DayScore.reset_day()
	get_tree().change_scene_to_file("res://main_level.tscn")
