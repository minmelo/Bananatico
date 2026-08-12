extends Area2D
class_name soma
@export var next_scene_path: String = ""
func _on_body_entered(body: Node2D) -> void:
	if body is Player:
		if next_scene_path != "":
			Global.last_level_path = next_scene_path
