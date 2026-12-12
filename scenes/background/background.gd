extends Node2D

@onready var road = $Road_markings
@onready var cacti = $Cacti
@onready var steering = $Steering_wheel
@onready var hand = $Hand
@onready var screen = $Screen

func _ready():
	# Start each animation and set up ping-pong
	for sprite in [road, cacti, steering, hand]:
		sprite.animation_finished.connect(_on_finished.bind(sprite))
		sprite.play("default")
	road.speed_scale = 2.0
	hand.speed_scale = 0.5

	# The screen follows the hand instead of animating itself
	screen.stop()
	screen.frame = 0
	hand.frame_changed.connect(_on_hand_frame_changed)

func _on_finished(sprite):
	# Finished forwards (sitting on the last frame): go backwards.
	# Finished backwards (sitting on frame 0): go forwards.
	if sprite.frame == 0:
		sprite.play("default")
	else:
		sprite.play_backwards("default")

func _on_hand_frame_changed():
	# Frame 2 is the pressing frame of the hand
	if hand.frame == 2:
		screen.frame = 1
	else:
		screen.frame = 0
