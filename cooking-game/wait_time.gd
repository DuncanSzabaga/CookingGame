extends Timer

func _ready() -> void:
	if DayScore.endless == false:
		if DayScore.current_day > 6:
			wait_time = randf_range(10.0, 20.0)
		elif DayScore.current_day > 4:
			wait_time = randf_range(15.0, 20.0)
		elif DayScore.current_day > 2:
			wait_time = randf_range(17.5, 20.0)
		else:
			wait_time = 20.0
