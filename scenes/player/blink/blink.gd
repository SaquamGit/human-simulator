extends Node2D

@onready var left_eye = $LeftEye
@onready var right_eye = $RightEye

const speed := 36.0
var left_amt := 0.0
var right_amt := 0.0
func _ready():
	left_eye.stop()
	right_eye.stop()
	
func _process(delta):
	var l = 4.0 if Input.is_action_pressed("blink_left") else 0.0
	var r = 4.0 if Input.is_action_pressed("blink_right") else 0.0
	left_amt = move_toward(left_amt, l, speed * delta)
	right_amt = move_toward(right_amt, r, speed * delta)
	update_eye(left_eye, left_amt)
	update_eye(right_eye, right_amt)

func update_eye(eye, amt):
	eye.visible = amt > 0.0
	if amt > 0.0:
		eye.frame = int(ceil(amt)) - 1
