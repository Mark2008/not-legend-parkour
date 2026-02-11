extends Node2D
class_name Game

@onready var level_indicator: LevelIndicator = $CanvasLayer/LevelIndicator
@onready var level_manager: LevelManager = $LevelManager
@onready var player: Player = $Player
@onready var camera_2d: Camera2D = $Player/Camera2D
@onready var kill_zone: KillZone = $KillZone

#@export_group("devtool")
@export var devtool_active: bool = false
@export var start_level: int = 1

func _ready() -> void:
	# register self to Global
	Global.game = self
	if not devtool_active:
		$CanvasLayer/DevTool.queue_free()
		goto_level(1)
	else:
		goto_level(start_level)
	
func next_level() -> void:
	goto_level(get_level_num() + 1)
	
func is_devtool_active() -> bool:
	return devtool_active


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
	
	camera_2d.position_smoothing_enabled = false
	camera_2d.global_position = Vector2(0, 0)
	camera_2d.position_smoothing_enabled = true
	
	# damera expand: easteregg
	

	# killzone
	kill_zone.position.y = level_manager.get_camera_cap_bottom()

func flag_capture() -> void:
	next_level()
	
func player_died() -> void:
	player.reset()

func reset() -> void:
	player.reset()
	
func get_level_num() -> int:
	return level_manager.get_level_num()
