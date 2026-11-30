extends Node

var dialogue_lines: Array[String] = []
var current_line_index = 0

var text_box: Customer

var is_dialogue_active = false
var can_advance_line = false


func start_dialogue(customer: Customer, lines: Array[String]):
	if is_dialogue_active or lines.is_empty():
		return

	text_box = customer
	dialogue_lines = lines
	current_line_index = 0

	if not text_box.finished_displaying.is_connected(_on_text_box_finished_displaying):
		text_box.finished_displaying.connect(_on_text_box_finished_displaying)

	is_dialogue_active = true
	_show_text_box()


func _show_text_box():
	can_advance_line = false
	text_box.display_text(dialogue_lines[current_line_index])


func _on_text_box_finished_displaying():
	can_advance_line = true
