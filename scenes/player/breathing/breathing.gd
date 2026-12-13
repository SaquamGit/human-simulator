extends Node2D

@onready var border = $Border

const INHALE_SPEED = 0.7    # units per seccond
const EXHALE_SPEED = 0.1

var breath := 0.0    # 0.0 = full, 1.0 = empty

func _process(delta):
	if Input.is_action_pressed("breathe"):
		var target = 0.0
		breath = move_toward(breath, target, INHALE_SPEED * delta)
	else:
		var target = 1.0
		breath = move_toward(breath, target, EXHALE_SPEED * delta)
	border.modulate.a = breath 
	
	if breath == 1.0:
		Game.game_over(Game.Death.SUFFOCATED)
