extends Node

signal score_changed(new_score: int)

enum Death {
	SUFFOCATED,
	PUPILFAIL,
	EYESBLURRY,
	EYESCLOSED,
	}

const DEATH_MESSAGES = {
		Death.SUFFOCATED: [
			"You must breathe to stay alive.", 
			"It's okay. Just breathe. In and out."
			],
		Death.PUPILFAIL: [
			"Let your eyes drift and your car will do it too.", 
			"Adjust your pupil size to see your phone-- I mean the road.",
			"Focus your eyes with the scroll wheel."
			],
		Death.EYESBLURRY: [
			"Blink if you need help", 
			"You have eyelids for a reason. Use them.",
			],
		Death.EYESCLOSED: [
			"Eyes on the road.", 
			"Open your eyes.",
			],
		
}

var is_game_over := false
var death_cause := -1  # -1 = unknown

var score := 0
var high_score := 0


func add_score(amount: int):
	score += amount
	score_changed.emit(score)
	print(score)
	
func reset():
	score = 0
	death_cause = -1
	is_game_over = false
	score_changed.emit(score)
	
func game_over(cause: Death):
	if is_game_over:
		return
	is_game_over = true
	death_cause = cause
	
	if score > high_score:
		high_score = score
	get_tree().change_scene_to_file("res://scenes/menus/death-screen/death_screen.tscn")

		
		
	
	
