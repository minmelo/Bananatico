extends Button

@export var next_scene_path : String = "res://Cenas/cena_2.tscn"

func _ready():
	grab_focus() # permite que o botão receba o Enter / teclas

func _input(event):
	if event.is_action_pressed("ui_up"):
		_on_pressed()

func _on_pressed():
	get_tree().change_scene_to_file(next_scene_path)
