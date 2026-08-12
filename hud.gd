extends CanvasLayer

@export var fase_nome: String = ""

@onready var score_label = $scores
@onready var heart = $livesconteiner/BananaPixelArtPng
@onready var heart2 = $livesconteiner/BananaPixelArtPng2
@onready var heart3 = $livesconteiner/BananaPixelArtPng3

func _ready():
	Global.score = Global.score
	print("restantes:", Global.get_remaining_levels())
	
func _process(_delta):
	_update_ui()
func _update_ui():
	score_label.text = "Score: %d" % Global.score
	var hearts = [heart, heart2, heart3]
	for i in range(3):
		hearts[i].visible = i < Global.lives 
