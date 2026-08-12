extends Node2D

@onready var question_label: Label = $QuestionLabel
@onready var next_level_button: Button = $NextLevelButton
@onready var answer_timer: Timer = $AnswerTimer
@onready var timer_label: Label = $TimerLabel

@onready var option_blocks: Array = [
	$OptionA,
	$OptionB,
	$OptionC,
	$OptionD,
]

# Sprites dos números (ajuste os caminhos para seus arquivos!)
var num_4 = preload("res://Assets/pixil-frame-0 (13).png")
var num_5 = preload("res://pixil-frame-0 (14).png")
var num_6 = preload("res://Assets/pixil-frame-0 (15).png")
var num_7 = preload("res://Assets/pixil-frame-0 (16).png")
var num_2 = preload("res://Assets/pixil-frame-0 (18).png")
var num_3 = preload("res://Assets/pixil-frame-0 (19).png")

# 🔢 PERGUNTAS DE SOMA (por VALOR)
var perguntas = [
	{
		"pergunta": "Quanto é 2 + 3?",
		"opcoes": [4, 5, 6, 7], # valores que vão virar sprites
		"correta": 5,
	},
	{
		"pergunta": "Quanto é 5 + 2?",
		"opcoes": [6, 7, 3, 2],
		"correta": 7,
	},
]

var indice_pergunta: int = 0

func _ready() -> void:
	# garante que sempre começa da primeira pergunta
	indice_pergunta = 0
	next_level_button.hide()

	# conecta blocos
	for bloco in option_blocks:
		if bloco != null:
			# só pra garantir que não ficou nenhuma conexão antiga bugada
			if bloco.selecionado.is_connected(_on_bloco_selecionado):
				bloco.selecionado.disconnect(_on_bloco_selecionado)
			bloco.selecionado.connect(_on_bloco_selecionado)

	# Timer de 30 segundos
	if answer_timer:
		answer_timer.wait_time = 30.0
		answer_timer.one_shot = true
		answer_timer.start()
		if not answer_timer.timeout.is_connected(_on_answer_timer_timeout):
			answer_timer.timeout.connect(_on_answer_timer_timeout)

	carregar_pergunta()
	next_level_button.pressed.connect(_on_next_level_button_pressed)


func numero_para_sprite(n: int) -> Texture2D:
	match n:
		2: return num_2
		3: return num_3
		4: return num_4
		5: return num_5
		6: return num_6
		7: return num_7

		_: return null


func carregar_pergunta() -> void:
	var p = perguntas[indice_pergunta]

	question_label.text = p["pergunta"]

	# reinicia o tempo pra essa pergunta
	if answer_timer:
		answer_timer.start()

	var opcoes = p["opcoes"]
	var resposta_correta = int(p["correta"])

	# debug pra ver qual pergunta está carregando
	print("--- Carregando pergunta SOMA índice: ", indice_pergunta, " texto: ", p["pergunta"])

	for i in range(option_blocks.size()):
		var bloco = option_blocks[i]
		if bloco == null:
			continue

		var numero: int = int(opcoes[i])
		var textura: Texture2D = numero_para_sprite(numero)
		var correta: bool = (numero == resposta_correta)

		# debug: ver o que cada bloco está exibindo
		print("Bloco ", i, " mostra ", numero, " | correta? ", correta, " | resposta_correta = ", resposta_correta)

		bloco.configurar(textura, correta)


func _on_bloco_selecionado(eh_correta: bool) -> void:
	print("Resposta escolhida. Acertou? ", eh_correta, "| pergunta índice: ", indice_pergunta)

	if eh_correta:
		indice_pergunta += 1

		if indice_pergunta >= perguntas.size():
			question_label.text = "Você concluiu a fase de soma!"
			next_level_button.show()
			if answer_timer:
				answer_timer.stop()
			Global.mark_completed(get_tree().current_scene.scene_file_path)
			print("Fase concluída! Adicionado:", get_tree().current_scene.scene_file_path)
			# Força o fase chooser atualizar imediatamente
			var chooser = get_tree().get_first_node_in_group("fase_chooser")
			if chooser:
				chooser.atualizar_botoes()
			var next_block = get_tree().get_first_node_in_group("next_level_block")
			if next_block:
				next_block.atualizar_visibilidade()

		else:
			question_label.text = "Acertou! Próxima pergunta..."
			carregar_pergunta()
	else:
		Global.score = max(Global.score - 100, 0) # não deixa score negativo
		Global.lives = max(Global.lives - 1, 0)    # não deixa vidas negativas
		question_label.text = "Errou! Perdeu 1 vida e 100 pontos."
		print("Score:", Global.score, "| Lives:", Global.lives)
		var restart_timer = Timer.new()
		restart_timer.one_shot = true
		restart_timer.wait_time = 1.5 # 1.5 segundos para mostrar a mensagem
		add_child(restart_timer)
		restart_timer.start()
		restart_timer.timeout.connect(func():
			if Global.lives <= 0:
				get_tree().change_scene_to_file("res://Cenas/tela_derrota.tscn")
			else:
				get_tree().reload_current_scene()
		)


func _on_next_level_button_pressed() -> void:
	get_tree().change_scene_to_file("res://Cenas/FaseSub.tscn") # ajuste pro nome da próxima fase


func _on_answer_timer_timeout() -> void:
	get_tree().change_scene_to_file("res://Cenas/tela_derrota.tscn")


func _process(delta: float) -> void:
	if answer_timer and timer_label:
		timer_label.text = "Tempo: " + str(int(ceil(answer_timer.time_left)))
