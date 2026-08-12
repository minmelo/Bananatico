extends Control
@onready var nome_input = $nome
func _ready():
	var ranked = ScoreManager.get_ranked_scores()
	print("RANKING ATUAL:", ranked)
	show_rankings() 
	
func _on_continuar_pressed() -> void:
	Global.reset_for_new_game()
	var nome_jogador = nome_input.text.strip_edges()
	if nome_jogador == "":
		print("Por favor, digite um nome válido!")
		return
	Global.player_name = nome_jogador  # <--- usar o valor digitado
	get_tree().change_scene_to_file("res://Cenas/cutscene.tscn")

func show_rankings():
	var ranked = ScoreManager.get_ranked_scores()

	var list = $ScrollContainer/ScoreList
	for child in list.get_children():
		child.queue_free()

	for i in range(min(10, ranked.size())):
		var entry = ranked[i]
		var label = Label.new()
		label.text = str(i+1) + ". " + entry["name"] + " - " + str(entry["score"])
		list.add_child(label)


func _on_voltar_pressed() -> void:
	get_tree().change_scene_to_file("res://Cenas/tela_inicial.tscn")
