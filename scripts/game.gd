extends Node

signal score_changed(new_score: int)

var score := 0

func add_score(amount: int):
	score += amount
	score_changed.emit(score)
	print(score)
	
func reset_score():
	score = 0
	score_changed.emit(score)
