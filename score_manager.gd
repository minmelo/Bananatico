extends Node
var save_path := "user://scores.json"

# Salvar uma nova pontuação
func save_score(player_name: String, player_score: int):
	var data = load_scores()

	data.append({
		"name": player_name,
		"score": player_score
	})

	var file = FileAccess.open(save_path, FileAccess.WRITE)
	file.store_string(JSON.stringify(data))
	file.close()

# Carregar todas as pontuações
func load_scores() -> Array:
	if not FileAccess.file_exists(save_path):
		return []

	var file = FileAccess.open(save_path, FileAccess.READ)
	var content = file.get_as_text()
	file.close()

	var result = JSON.parse_string(content)
	return result if result != null else []

# Retorna o ranking ordenado (maior pontuação primeiro)
func get_ranked_scores() -> Array:
	var scores = load_scores()
	scores.sort_custom(func(a, b):
		return a["score"] > b["score"]
	)
	return scores
