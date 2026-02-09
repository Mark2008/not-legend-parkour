extends Node2D
class_name LevelManager


@export var levels: Array[PackedScene]


@export var level_idx = 0

var current_level: Level = null

func next_level() -> bool:
	if level_idx >= len(levels):
		return false
	
	if current_level != null:
		current_level.queue_free()
	
	current_level = levels[level_idx].instantiate() as Level
	add_child(current_level)
	
	level_idx += 1
	return true

func get_level() -> int:
	return level_idx

func get_title() -> String:
	return current_level.title
