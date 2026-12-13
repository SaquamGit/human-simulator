extends Control

@onready var high_score_label = $HighScore
@onready var buttons = $Buttons

func _ready():
	high_score_label.text = "HIGH SCORE: " + str(Game.high_score).replace("0", "O")

	$Buttons/Play.pressed.connect(_on_play_pressed)
	$Buttons/Quit.pressed.connect(_on_quit_pressed)

	# hide quit button on browsers
	if OS.has_feature("web"):
		$Buttons/Quit.hide()

func _on_play_pressed():
	Game.reset()
	get_tree().change_scene_to_file("res://scenes/main.tscn")

func _on_quit_pressed():
	get_tree().quit()
