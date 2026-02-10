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
	
func goto_level(lvl_idx: int) -> bool:
	if level_idx >= len(levels) or level_idx < 0:
		return false
		
	if current_level != null:
		current_level.queue_free()
		
	current_level = levels[lvl_idx].instantiate() as Level
	add_child(current_level)
	level_idx = lvl_idx + 1
	return true

func get_level() -> int:
	return level_idx

func get_title() -> String:
	return current_level.title
	
	
# see also : level.gd

func get_camera_cap_left() -> int:
	if current_level.camera_cap_left != -99999999:
		return current_level.camera_cap_left
		
	return current_level.get_used_rect().position.x * 16


func get_camera_cap_top() -> int:
	if current_level.camera_cap_top != -99999999:
		return current_level.camera_cap_top
		
	return current_level.get_used_rect().position.y * 16


func get_camera_cap_right() -> int:
	if current_level.camera_cap_right != 99999999:
		return current_level.camera_cap_right
		
	var rect := current_level.get_used_rect()
	return (rect.position.x + rect.size.x) * 16


func get_camera_cap_bottom() -> int:
	if current_level.camera_cap_bottom != 99999999:
		return current_level.camera_cap_bottom
		
	var rect := current_level.get_used_rect()
	return (rect.position.y + rect.size.y) * 16
	
func get_level_num() -> int:
	return level_idx + 1
