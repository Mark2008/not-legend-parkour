extends Node2D

func _input(event: InputEvent) -> void:
	if event.is_pressed():
		start_game()
		return

func start_game() -> void:
	#get_tree().change_scene_to_file("res://scene/game.tscn")
	if not SceneManager.is_transitioning:
		SceneManager.change_scene(
			"res://scene/game.tscn", {
				"pattern_enter": "fade",
				"pattern_leave": "fade",
			}
		)
