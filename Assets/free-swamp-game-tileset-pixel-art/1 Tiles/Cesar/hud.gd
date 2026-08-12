extends CanvasLayer

func _ready():
	Global.time_left = Global.initial_time
	Global.last_level_path = get_tree().current_scene.scene_file_path
