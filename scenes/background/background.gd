extends Control

@onready var road = $Road_markings
@onready var cacti = $Cacti
@onready var steering = $Steering_wheel
@onready var hand = $Hand
@onready var screen = $Screen

func _ready():
	# Start each animation and set up ping-pong
	for sprite in [road, steering, hand]:
		sprite.sprite_frames.set_animation_loop("default", false)
		sprite.animation_finished.connect(_on_finished.bind(sprite))
		sprite.play("default")
	road.speed_scale = 3.0
	hand.speed_scale = 3.0
	steering.speed_scale = 2.0
	cacti.speed_scale = 3.0

	# The screen follows the hand instead of animating itself
	screen.stop()
	screen.frame = 0
	hand.frame_changed.connect(_on_hand_frame_changed)
	
	cacti.sprite_frames.set_animation_loop("default", false)
	cacti.hide()
	cacti.animation_finished.connect(_on_cacti_finished)
	_wait_then_play_cacti()


func _on_finished(sprite):
	# Finished forwards (sitting on the last frame): go backwards.
	# Finished backwards (sitting on frame 0): go forwards.
	if sprite.frame == 0:
		sprite.play("default")
	else:
		sprite.play_backwards("default")

func _on_hand_frame_changed():
	# Frame 0 is the pressing frame of the hand
	if hand.frame == 0:
		Game.add_score(1)
		screen.frame = 1
	else:
		screen.frame = 0
		

func _on_cacti_finished():
	cacti.hide()
	_wait_then_play_cacti()

func _wait_then_play_cacti():
	await get_tree().create_timer(randf_range(2.0, 8.0)).timeout
	cacti.show()
	cacti.play("default")
