extends Control

@onready var bg = $background
@onready var you = $background/you
@onready var died = $background/died
@onready var msg = $"death-message"

var time = 0.0
var start_time = 0.0

var YOU_PLAYED = false
var DIED_PLAYED = false
var CRASH_PLAYED = false

# START = beginning of fading animaton, END = end of fading animation
const BG_START_TIME = 0.0
const BG_END_TIME = 800.0
const YOU_START_TIME = 1400.0
const YOU_END_TIME = 1600.0
const DIED_START_TIME = 2300.0
const DIED_END_TIME = 2500.0

const MSG_START_TIME = 4000.0
const MSG_END_TIME = 4300.0
const MAIN_MENU_TIME = 8000.0

func _ready():
	start_time = Time.get_ticks_msec()
	$crashAudio.play()
	msg.text = Game.DEATH_MESSAGES.get(Game.death_cause, [msg.text]).pick_random()

func _process(_delta):
	time = Time.get_ticks_msec() - start_time
	bg.self_modulate.a = fade(BG_START_TIME, BG_END_TIME)
	you.modulate.a = fade(YOU_START_TIME, YOU_END_TIME)
	died.modulate.a = fade(DIED_START_TIME, DIED_END_TIME)
	
	msg.modulate.a = fade(MSG_START_TIME, MSG_END_TIME)
	bg.modulate.v = 1.0 - fade(MSG_START_TIME, MSG_END_TIME)
	
	if time >= YOU_START_TIME and YOU_PLAYED == false: 
		$youAudio.play()
		YOU_PLAYED = true
	
	if time >= DIED_START_TIME and DIED_PLAYED == false: 
		$diedAudio.play()
		DIED_PLAYED = true
	
	if time >= MAIN_MENU_TIME or Input.is_action_just_pressed("skip_death_screen"):
		get_tree().change_scene_to_file("res://scenes/menus/main-menu/main_menu.tscn")
		
func fade(start: float, end: float):
	return clampf((time - start) / (end - start), 0.0, 1.0)
