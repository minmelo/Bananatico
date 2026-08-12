extends StaticBody2D

@export var next_scene_path: String = "res://Cenas/FaseSub.tscn"

func on_hit_from_baixo() -> void:
	# Chamado pelo Player quando bate a cabeça
	var tree := get_tree()
	if tree != null:
		tree.change_scene_to_file(next_scene_path)
	else:
		push_error("NextLevelBlock: get_tree() retornou null, o nó provavelmente não está na SceneTree.")
