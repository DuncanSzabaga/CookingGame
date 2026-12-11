extends Timer


func _ready() -> void:
	if DayScore.endless == false:
		if DayScore.current_day > 6:
			wait_time = 420
		elif DayScore.current_day > 4:
			wait_time = 360
		else:
			wait_time = 300
