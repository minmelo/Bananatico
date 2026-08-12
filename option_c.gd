extends StaticBody2D

signal selecionado(eh_correta: bool)

var eh_correta: bool = false

func configurar(valor, correta: bool) -> void:
	eh_correta = correta

	# Se for textura → usa Sprite2D
	if valor is Texture2D and has_node("Sprite2D"):
		$Sprite2D.texture = valor

	# Se for texto → usa Label (caso você queira em alguma fase)
	elif valor is String and has_node("Label"):
		$Label.text = valor

func on_hit_from_baixo() -> void:
	selecionado.emit(eh_correta)
