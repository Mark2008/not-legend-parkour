extends Node2D
class_name Game

@onready var level_indicator: LevelIndicator = $CanvasLayer/LevelIndicator
@onready var level_manager: LevelManager = $LevelManager
@onready var player: Player = $Player

func _ready() -> void:
	next_level()


func next_level() -> void:
	var next_able := level_manager.next_level()
	
	if not next_able:
		return
	
	var lvl := level_manager.get_level()
	var title := level_manager.get_title()
	
	player.position = Vector2.ZERO
	
	level_indicator.present(lvl, title)

func flag_capture() -> void:
	next_level()
	
func player_died() -> void:
	player.reset()
