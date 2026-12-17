extends CanvasLayer


func _ready() -> void:
	visible = false

func _process(delta: float) -> void:
	pass

func _on_quit_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/ui/main_menu.tscn")

func _on_try_again_pressed() -> void:
	get_tree().reload_current_scene()
