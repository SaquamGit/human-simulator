extends Label


func _ready():
	Game.score_changed.connect(_on_score_changed)
	text = str(Game.score).replace("0", "O")    #totally optimal way to get rid of the zero glyph

func _on_score_changed(new_score):
	text = str(new_score).replace("0", "O")
