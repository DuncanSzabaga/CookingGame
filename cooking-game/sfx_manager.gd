extends Node

func global_play_sound(sound: AudioStream, volume: float = -20.0):
	$AudioStreamPlayer.stream = sound
	$AudioStreamPlayer.volume_db = volume
	$AudioStreamPlayer.play()
