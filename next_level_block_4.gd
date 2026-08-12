extends StaticBody2D

@export var next_scene_path: String = "res://Cenas/FaseExpressao.tscn"

func _ready() -> void:
	atualizar_visibilidade()

func atualizar_visibilidade() -> void:
	# Substitui empty() por size() == 0
	var todas_completas := Global.get_remaining_levels().size() == 0

	visible = todas_completas

	var col = get_node_or_null("CollisionShape2D")
	if col:
		col.disabled = not todas_completas

	process_mode = Node.PROCESS_MODE_INHERIT if todas_completas else Node.PROCESS_MODE_DISABLED

func on_hit_from_baixo() -> void:
	# Só permite passar se todas as fases completadas
	if Global.get_remaining_levels().size() > 0:
		return

	var tree := get_tree()
	if tree != null:
		tree.change_scene_to_file(next_scene_path)
	else:
		push_error("get_tree() retornou null em NextLevelBlock")
