extends Area2D
class_name porta
func _on_body_entered(body: Node2D) -> void:
	if body is Player:
		get_tree().change_scene_to_file("res://Cenas/jacare.tscn")
