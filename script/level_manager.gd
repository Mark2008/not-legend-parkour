extends Node2D
class_name LevelManager


@export var levels: Array[PackedScene]


@export var level_num = 0

var current_level: Level = null
	
func goto_level(lvl: int) -> bool:
	if lvl > len(levels) or lvl <= 0:
		return false
		
	if current_level != null:
		current_level.queue_free()
		
	current_level = levels[lvl - 1].instantiate() as Level
	add_child(current_level)
	level_num = lvl
	print(lvl, ' ' , level_num)
	return true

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
	return level_num
