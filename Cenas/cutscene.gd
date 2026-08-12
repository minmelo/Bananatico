extends Node2D


func _on_animated_sprite_2d_animation_finished() -> void:
	get_tree().change_scene_to_file("res://Cenas/cena_1.tscn")
