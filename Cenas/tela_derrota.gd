extends Control


func _on_recomeçar_pressed() -> void:
	Global.reset_for_new_game()
	get_tree().change_scene_to_file("res://Cenas/cena_1.tscn")
