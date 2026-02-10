extends Control


@onready var level_line_edit: LineEdit = $VBoxContainer/HBoxContainer/LevelLineEdit
@onready var game: Game = $"../.."

func _on_goto_button_button_down() -> void:
	var level = int(level_line_edit.text) - 1
	print('[dev] going to ' + str(level))
	
	game.goto_level(level)

func _on_reset_button_button_down() -> void:
	game.reset()

func _on_go_back_button_down() -> void:
	game.goto_level(game.get_level_num() - 2)
	print('[dev] going to ' + str(game.get_level_num() - 2))
	
func _on_go_front_button_down() -> void:
	game.next_level()
