extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_play_button_pressed() -> void:
	DayScore.endless = false
	get_tree().change_scene_to_file("res://main_level.tscn")


func _on_endless_button_pressed() -> void:
	DayScore.endless = true
	DayScore.tutorial_active = false
	DayScore.current_day = 1
	DayScore.num_customers = DayScore.customers_per_level[0]
	DayScore.reset_day()
	get_tree().change_scene_to_file("res://main_level.tscn")


func _on_quit_button_pressed() -> void:
	get_tree().quit()


func _on_control_button_pressed() -> void:
		get_tree().change_scene_to_file("res://Scenes/controls.tscn")
