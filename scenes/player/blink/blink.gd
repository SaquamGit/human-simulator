extends Node2D

@onready var left_eye = $LeftEye
@onready var right_eye = $RightEye
@onready var grain = $Grain
@onready var Lblur = $EyeBlurL
@onready var Rblur = $EyeBlurR

const DEATH_BLUR := 1.0   # blur level that counts as "too blurry"
const DEATH_TIME := 3.0   # seconds either condition must last
var blurry_time := 0.0
var dead := false

const GRAIN_DELAY := 0.1
const GRAIN_FADE_TIME := 2.0
const GRAIN_MAX := 0.15
const BLUR_MAX := 1.0
const BLUR_FADE_TIME := 2.0
const BLUR_DELAY := 3.0
var OPEN_TIMEL := 0.0
var OPEN_TIMER := 0.0
var closed_time := 0.0
const speed := 36.0
var left_amt := 0.0
var right_amt := 0.0
func _ready():
	left_eye.stop()
	right_eye.stop()
	Lblur.material = Lblur.material.duplicate()
	Rblur.material = Rblur.material.duplicate()
	
func _process(delta):
	var l = 4.0 if Input.is_action_pressed("blink_left") else 0.0
	var r = 4.0 if Input.is_action_pressed("blink_right") else 0.0
	left_amt = move_toward(left_amt, l, speed * delta)
	right_amt = move_toward(right_amt, r, speed * delta)
	update_eye(left_eye, left_amt)
	update_eye(right_eye, right_amt)
	if left_amt >= 4.0:
		OPEN_TIMEL = 0.0
	else:
		OPEN_TIMEL += delta
		
	if right_amt >= 4.0:
		OPEN_TIMER = 0.0
	else:
		OPEN_TIMER += delta
		
	var both_closed = left_amt >= 4.0 and right_amt >= 4.0
	if both_closed:
		closed_time += delta
	else:
		closed_time = 0.0
	var t = clamp((closed_time - GRAIN_DELAY) / GRAIN_FADE_TIME, 0.0, 1.0)
	var bL = clamp((OPEN_TIMEL - BLUR_DELAY) / BLUR_FADE_TIME, 0.0, 1.0)
	var bR = clamp((OPEN_TIMER- BLUR_DELAY) / BLUR_FADE_TIME, 0.0, 1.0)
	grain.material.set_shader_parameter("intensity", t * GRAIN_MAX)
	Lblur.material.set_shader_parameter("blur", bL * BLUR_MAX)
	Rblur.material.set_shader_parameter("blur", bR * BLUR_MAX)
	
	var blurry = bL * BLUR_MAX >= DEATH_BLUR and bR * BLUR_MAX >= DEATH_BLUR
	if blurry:
		blurry_time += delta
	else:
		blurry_time = 0.0

	if not dead:
		if blurry_time >= DEATH_TIME:
			dead = true
			Game.game_over(Game.Death.EYESBLURRY)
		elif closed_time >= DEATH_TIME:
			dead = true
			Game.game_over(Game.Death.EYESCLOSED)

func update_eye(eye, amt):
	eye.visible = amt > 0.0
	if amt > 0.0:
		eye.frame = int(ceil(amt)) - 1
