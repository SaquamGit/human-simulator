extends Label


func _ready():
	Game.score_changed.connect(_on_score_changed)
	text = str(Game.score).replace("0", "O")    #totally optimal way to get rid of the zero glyph
	
func _process(delta):
	modulate.h += delta / 5
	if modulate.h >= 1.0:
		modulate.h = 0.0

func _on_score_changed(new_score):
	text = str(new_score).replace("0", "O")
