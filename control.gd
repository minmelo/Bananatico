extends Control

func _on_jogar_pressed() -> void:
	Global.reset_for_new_game()
	get_tree().change_scene_to_file("res://Cenas/tela_score.tscn")


func _on_sair_pressed() -> void:
	get_tree().quit()
