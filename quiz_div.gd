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

# Sprites dos números (ajusta os caminhos pros seus arquivos!)
var num_1 = preload("res://Assets/pixil-frame-0 (17).png")
var num_2 = preload("res://Assets/pixil-frame-0 (18).png")
var num_3 = preload("res://Assets/pixil-frame-0 (19).png")
var num_4 = preload("res://Assets/pixil-frame-0 (13).png")
var num_5 = preload("res://pixil-frame-0 (14).png")
var num_6 = preload("res://Assets/pixil-frame-0 (15).png")
var num_7 = preload("res://Assets/pixil-frame-0 (16).png")


# 🔢 PERGUNTAS DE DIVISÃO (por VALOR)
var perguntas = [
	{
		"pergunta": "Quanto é 8 ÷ 2?",
		"opcoes": [2, 3, 4, 5],  # valores das opções
		"correta": 4,            # resposta correta = 4
	},
	{
		"pergunta": "Quanto é 9 ÷ 3?",
		"opcoes": [2, 3, 4, 5],
		"correta": 3,
	},
]

var indice_pergunta: int = 0

func _ready() -> void:
	next_level_button.hide()

	# Conecta blocos
	for bloco in option_blocks:
		if bloco != null and not bloco.selecionado.is_connected(_on_bloco_selecionado):
			bloco.selecionado.connect(_on_bloco_selecionado)

	# Timer de 30s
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
		1: return num_1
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

	# Reinicia o tempo pra essa pergunta
	if answer_timer:
		answer_timer.start()

	var opcoes = p["opcoes"]
	var resposta_correta = int(p["correta"])

	for i in range(option_blocks.size()):
		var bloco = option_blocks[i]
		if bloco == null:
			continue

		var numero: int = int(opcoes[i])
		var textura: Texture2D = numero_para_sprite(numero)
		var correta: bool = (numero == resposta_correta)

		bloco.configurar(textura, correta)


func _on_bloco_selecionado(eh_correta: bool) -> void:
	if eh_correta:
		indice_pergunta += 1

		if indice_pergunta >= perguntas.size():
			question_label.text = "Você foi muito bem na divisão!"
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
	# Depois da divisão, vai pra próxima fase (vitória, revisão, etc.)
	# Troca esse caminho pra cena que você quiser:
	get_tree().change_scene_to_file("res://Cenas/cena_2.tscn")


func _on_answer_timer_timeout() -> void:
	# Acabou o tempo → game over
	get_tree().change_scene_to_file("res://Cenas/tela_derrota.tscn")


func _process(delta: float) -> void:
	if answer_timer and timer_label:
		timer_label.text = "Tempo: " + str(int(ceil(answer_timer.time_left)))
