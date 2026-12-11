extends Node2D

@onready var border = $Border

const SPEED = 0.1
var breath := 1.0 #start at full breath

func _process(delta):
	var target = 1.0 if Input.is_action_pressed("breathe") else 0.0
	breath = move_toward(breath, target, SPEED * delta)
	border.modulate.a = breath
	
