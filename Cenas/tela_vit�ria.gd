extends Control
func _on_finalizar_pressed() -> void:
	get_tree().change_scene_to_file("res://Cenas/tela_inicial.tscn")


func _on_salvar_pressed() -> void:
	get_tree().change_scene_to_file("res://Cenas/tela_score.tscn")
	ScoreManager.save_score(Global.player_name, Global.score)
	
