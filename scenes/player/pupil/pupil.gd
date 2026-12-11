extends Node2D

@onready var tint = $tint

var rng = RandomNumberGenerator.new()

const SPEED = 0.2
var size = 0.5 
var target = 0.5
var time_until_change = 2

func _process(delta):
	if time_until_change <= 0:
		target = rng.randf_range(0, 1)
		time_until_change = 50
	size = move_toward(size, target, SPEED * delta)
	
	size = clampf(size, 0.0, 1.0)
	tint.color.v = size
	time_until_change -= 1
	
	if size < 0.5:
		tint.color = Color(0, 0, 0, 0.5 - size)
	else:
		tint.color = Color(1, 1, 1, size - 0.5)
		
	print(tint.color)

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("pupil_bigger"): size += 0.03
	if event.is_action_pressed("pupil_smaller"): size -= 0.03
