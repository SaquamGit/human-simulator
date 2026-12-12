extends Node2D

@onready var heartbeat = $heartbeat


func _process(delta):
	if Input.is_action_just_pressed("heartbeat"): 
		heartbeat.play()
		
