extends Control

const FASE_PATHS = {
	"soma": "res://Cenas/FaseSoma.tscn",
	"sub":  "res://Cenas/FaseSub.tscn",
	"mult": "res://Cenas/FaseMult.tscn",
	"div":  "res://Cenas/FaseDiv.tscn",
}

func _ready() -> void:
	atualizar_botoes()
	_conectar_blocos()

# mostra apenas fases não concluídas e também oculta a fase atual
func atualizar_botoes() -> void:
	var restantes = Global.get_remaining_levels() # retorna array de paths
	var nomes_restantes := []
	for path in restantes:
		var nome = path.get_file().get_basename().replace("Fase", "").to_lower()
		nomes_restantes.append(nome)

	# remove a fase atual (não pode escolher a fase em que está)
	if Global.fase_atual != "":
		nomes_restantes.erase(Global.fase_atual)

	# ⬇️ AS CHAMADAS PRECISAM FICAR AQUI DENTRO ⬇️
	definir_visibilidade_fase($Soma, "soma" in nomes_restantes)
	definir_visibilidade_fase($Sub,  "sub"  in nomes_restantes)
	definir_visibilidade_fase($Mult, "mult" in nomes_restantes)
	definir_visibilidade_fase($Div,  "div"  in nomes_restantes)

# conecta o sinal customizado "hit_from_baixo" de cada Area2D (se existir)
func _conectar_blocos() -> void:
	var mapa = {
		$Soma: "soma",
		$Sub:  "sub",
		$Mult: "mult",
		$Div:  "div"
	}
	for node in mapa.keys():
		var fase = mapa[node]
		if node and node.has_signal("hit_from_baixo"):
			if node.is_connected("hit_from_baixo", Callable(self, "_on_hit")):
				node.disconnect("hit_from_baixo", Callable(self, "_on_hit"))
			node.connect("hit_from_baixo", Callable(self, "_on_hit").bind(fase))

# chamada quando um bloco foi atingido pelo player (via sinal emitido pelo bloco)
func _on_hit(fase: String) -> void:
	if Global.fase_atual == fase:
		print("Já está nesta fase:", fase)
		return

	if not Global.is_level_completed(Global.fase_atual):
		print("Você precisa concluir a fase atual antes de escolher outra.")
		return

	if FASE_PATHS.has(fase):
		get_tree().change_scene_to_file(FASE_PATHS[fase])
	else:
		push_error("Fase inválida selecionada: " + str(fase))

# função que ativa ou desativa o nó da fase
func definir_visibilidade_fase(area: Area2D, ativo: bool) -> void:
	if not area:
		return

	area.visible = ativo

	var col = area.get_node_or_null("CollisionShape2D")
	if col:
		col.disabled = not ativo

	area.process_mode = Node.PROCESS_MODE_INHERIT if ativo else Node.PROCESS_MODE_DISABLED
