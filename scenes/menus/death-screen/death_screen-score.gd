extends Label


func _ready():
	text = "SCORE: " + str(Game.score).replace("0", "O")   #totally optimal way to get rid of the zero glyph part 2
	
