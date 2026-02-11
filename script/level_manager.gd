extends Node2D
class_name LevelManager



signal camera_expanded_left(int)	# scala
signal camera_expanded_right(int)	# scala
signal camera_expanded_up(int)	# scala
signal camera_expanded_down(int)	# scala
signal found_easter(int) # idx

const TILE_SIZE := 16

@export var levels: Array[PackedScene]


var cam_cap_left: int
var cam_cap_right: int
var cam_cap_top: int
var cam_cap_bottom: int

var level_num = 0
var current_level: Level = null

var visited_easters: Array[bool] = []

func camera_expand_process(player_position: Vector2) -> void:
	var rects: Array[Rect2i] = current_level.get_easter_rects()
	if rects.is_empty():
		return
		
	for i in len(rects):
		var rect := rects[i]
		var rect_scaled := Rect2i(rect.position * TILE_SIZE, rect.size * TILE_SIZE)
		
		if rect_scaled.has_point(player_position) and not visited_easters[i]:
			visited_easters[i] = true
			
			var new_left := rect_scaled.position.x
			var new_top := rect_scaled.position.y
			var new_right := rect_scaled.position.x + rect_scaled.size.x
			var new_bottom := rect_scaled.position.y + rect_scaled.size.y
			
			found_easter.emit(i)
			
			if new_left < cam_cap_left:
				cam_cap_left = new_left
				camera_expanded_left.emit(new_left)
			
			if cam_cap_right < new_right:
				cam_cap_right = new_right
				camera_expanded_right.emit(new_right)
			
			if new_top < cam_cap_top:
				cam_cap_top = new_top
				camera_expanded_up.emit(new_top)
				
			if cam_cap_bottom < new_bottom:
				cam_cap_bottom = new_bottom
				camera_expanded_down.emit(new_bottom)


func goto_level(lvl: int) -> bool:
	# level changing
	if lvl < 1 or len(levels) <= lvl:
		return false
		
	if current_level != null:
		current_level.queue_free()
		
	current_level = levels[lvl - 1].instantiate() as Level
	add_child(current_level)
	level_num = lvl
	
	# camera preset
	visited_easters.clear()
	visited_easters.resize(current_level.get_easter_rects().size())
	visited_easters.fill(false)

	# see also [level.gd]
	var used_rect := current_level.get_used_rect()
	cam_cap_left = max(
		current_level.camera_cap_left, 
		used_rect.position.x * TILE_SIZE
	)
	cam_cap_right = min(
		current_level.camera_cap_right,
		(used_rect.position.x + used_rect.size.x) * TILE_SIZE
	)
	cam_cap_top = max(
		current_level.camera_cap_top,
		used_rect.position.y * TILE_SIZE
	)
	cam_cap_bottom = min(
		current_level.camera_cap_bottom,
		(used_rect.position.y + used_rect.size.y) * TILE_SIZE
	)
	
	return true

func get_title() -> String:
	return current_level.title

func get_camera_cap_left() -> int:
	return cam_cap_left

func get_camera_cap_right() -> int:
	return cam_cap_right

func get_camera_cap_top() -> int:
	return cam_cap_top

func get_camera_cap_bottom() -> int:
	return cam_cap_bottom

func get_level_num() -> int:
	return level_num
