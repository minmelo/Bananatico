extends Area2D

@export_file("*.tscn") var next_level


func _on_area_2d_body_entered(body: Node2D) -> void:
	 if body.is_in_group("player"):
		get_tree().change_scene_to_file(next_level)
