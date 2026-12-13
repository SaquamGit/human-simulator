extends Label


func _ready():
	Game.score_changed.connect(_on_score_changed)
	text = "SCORE: I have no idea"   

func _on_score_changed(new_score):
	text = "SCORE: " + str(new_score).replace("0", "O")   #totally optimal way to get rid of the zero glyph part 2
