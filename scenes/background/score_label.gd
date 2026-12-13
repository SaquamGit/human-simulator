extends Label


func _ready():
	Game.score_changed.connect(_on_score_changed)
	text = str(Game.score)

func _on_score_changed(new_score):
	text = str(new_score)
