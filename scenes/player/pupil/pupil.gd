extends Node2D

@onready var tint = $tint
@onready var blur_rect = $ColorRect

var rng = RandomNumberGenerator.new()

const SPEED = 0.2
var size = 0.5 
var target = 0.5
var time_until_change = 2
var target_reached: bool = true
var time_since_change = 0.0

func _process(delta):
	if time_until_change <= 0:
		target = rng.randf_range(0, 1)
		target_reached = false
		time_until_change = 6
	if size != target && target_reached == false:
		size = move_toward(size, target, SPEED * delta)
	else:
		target_reached = true
	
	size = clampf(size, 0.0, 1.0)
	tint.color.v = size
	time_until_change -= delta
	
	if size <= 0.53 && size >= 0.44:
		time_since_change = 0.0
	
	if size < 0.5:
		tint.color = Color(0, 0, 0, 0.5 - size)
	else:
		tint.color = Color(1, 1, 1, size - 0.5)
	blur_rect.material.set_shader_parameter("pupil", size)
	
	if size > 0.53 or size < 0.44 :
		time_since_change += delta
		if time_since_change >= 0.8:
			Game.game_over(Game.Death.PUPILFAIL)


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("pupil_bigger"):
		size += 0.03
		target_reached = true
		if size <= 0.52 && size >= 0.48:
			size = 0.5
	if event.is_action_pressed("pupil_smaller"):
		size -= 0.03
		target_reached = true
		if size <= 0.52 && size >= 0.48:
			size = 0.5
			
