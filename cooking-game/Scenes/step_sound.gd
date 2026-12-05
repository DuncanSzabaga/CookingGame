extends AudioStreamPlayer3D

func _process(delta: float) -> void:
	if get_playback_position() <= 0.1 and playing:
		pitch_scale = randf_range(0.85, 1.15)
	pass
