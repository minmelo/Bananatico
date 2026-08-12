extends Node

var player_name: String = ""
var lives = 3
var score = 1000
var time_left = 360
var initial_time = 360

var fase_atual: String = ""   # "soma", "sub", "mult", "div"
var completed_levels: Array = []  # ["soma", "sub", ...]

# lista de fases (nomes, não paths!)
var all_levels := [
	"res://Cenas/FaseSoma.tscn",
	"res://Cenas/FaseSub.tscn",
	"res://Cenas/FaseMult.tscn",
	"res://Cenas/FaseDiv.tscn"
]


# paths
const FASE_PATHS = {
	"soma": "res://Cenas/FaseSoma.tscn",
	"sub":  "res://Cenas/FaseSub.tscn",
	"mult": "res://Cenas/FaseMult.tscn",
	"div":  "res://Cenas/FaseDiv.tscn",
}

var boss_level := "res://Cenas/FaseExpressao.tscn"


### ---------------------------
### SISTEMA DE FASES
### ---------------------------

func mark_completed(fase_nome: String):
	# garante que só salva o nome curto
	if fase_nome not in completed_levels:
		completed_levels.append(fase_nome)


func is_level_completed(fase_nome: String) -> bool:
	return fase_nome in completed_levels


func get_remaining_levels() -> Array:
	var restantes := []

	for fase in all_levels:
		if fase not in completed_levels:
			restantes.append(fase)

	return restantes


### ---------------------------
### RESET DE JOGO
### ---------------------------

func reset_for_new_game() -> void:
	lives = 3
	score = 1000
	time_left = initial_time
	completed_levels.clear()
	fase_atual = ""
