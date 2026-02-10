extends Node2D
class_name Game

@onready var level_indicator: LevelIndicator = $CanvasLayer/LevelIndicator
@onready var level_manager: LevelManager = $LevelManager
@onready var player: Player = $Player
@onready var camera_2d: Camera2D = $Player/Camera2D
@onready var kill_zone: KillZone = $KillZone

func _ready() -> void:
	# register self to Global
	Global.game = self
	
	goto_level(1)
	print(get_level_num())
	
func next_level() -> void:
	print(get_level_num())
	goto_level(get_level_num() + 1)
	#var next_able := level_manager.next_level()
	#if not next_able:
		#return
	#
	#var lvl := level_manager.get_level()
	#var title := level_manager.get_title()
	#
	#player.position = Vector2.ZERO
	#
	#level_indicator.present(lvl, title)
	#
	## camera
	#camera_2d.limit_bottom = level_manager.get_camera_cap_bottom()
	#camera_2d.limit_left = level_manager.get_camera_cap_left()
	#camera_2d.limit_right = level_manager.get_camera_cap_right()
	#camera_2d.limit_top = level_manager.get_camera_cap_top()
	#
	## killzone
	#kill_zone.position.y = level_manager.get_camera_cap_bottom() + 100
	
	
func goto_level(lvl_idx: int) -> void:
	var goto_able := level_manager.goto_level(lvl_idx)
	if not goto_able:
		return
		
	var lvl := level_manager.get_level_num()
	var title := level_manager.get_title()
	
	player.position = Vector2.ZERO
	
	level_indicator.present(lvl, title)
	
	# camera
	camera_2d.limit_bottom = level_manager.get_camera_cap_bottom()
	camera_2d.limit_left = level_manager.get_camera_cap_left()
	camera_2d.limit_right = level_manager.get_camera_cap_right()
	camera_2d.limit_top = level_manager.get_camera_cap_top()
	
	# killzone
	kill_zone.position.y = level_manager.get_camera_cap_bottom() + 100

func flag_capture() -> void:
	next_level()
	
func player_died() -> void:
	player.reset()

func reset() -> void:
	player.reset()
	
func get_level_num() -> int:
	return level_manager.get_level_num()
