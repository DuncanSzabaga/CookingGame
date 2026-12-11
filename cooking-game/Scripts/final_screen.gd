extends Control

@onready var score: Label = $Score

func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	score.text = "Congrats you beat the game!\n" + str(int(DayScore.end_day_score)) + "%"
	SfxManager.global_play_sound(preload("uid://k6cjxnt1wiqh"), -20.0)

func _on_button_pressed() -> void:
	DayScore.current_day = 1
	DayScore.num_customers = DayScore.customers_per_level[0]
	DayScore.reset_day()
	get_tree().change_scene_to_file("res://Scenes/MainMenu.tscn")
