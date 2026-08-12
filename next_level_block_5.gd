extends StaticBody2D

@export var next_scene_path: String = "res://Cenas/tela_vit�ria.tscn"

func on_hit_from_baixo() -> void:
	var tree := get_tree()
	if tree != null:
		tree.change_scene_to_file(next_scene_path)
	else:
		push_error("get_tree() retornou null em NextLevelBlock2")
