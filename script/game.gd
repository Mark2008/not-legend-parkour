extends Node2D
class_name Game

@onready var level_indicator: LevelIndicator = $CanvasLayer/LevelIndicator
@onready var level_manager: LevelManager = $LevelManager
@onready var player: Player = $Player
@onready var camera_2d: LimitTargetedCamera2D = $Player/LimitTargetedCamera2D
@onready var kill_zone: KillZone = $KillZone
@onready var slime_factory: SlimeFactory = $SlimeFactory
@onready var slime_guide: SlimeGuide = $SlimeFactory/SlimeGuide

#@export_group("devtool")
@export var devtool_active: bool = false
@export var start_level: int = 1

func _enter_tree() -> void:
	# register self to Global
	Global.game = self

func _ready() -> void:

	if not devtool_active:
		$CanvasLayer/DevTool.queue_free()
		goto_level(1)
	else:
		goto_level(start_level)
	
func _process(delta: float) -> void:
	level_manager.camera_expand_process(player.position)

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
	camera_2d.set_both_left(level_manager.get_camera_cap_left())
	camera_2d.set_both_right(level_manager.get_camera_cap_right())
	camera_2d.set_both_top(level_manager.get_camera_cap_top())
	camera_2d.set_both_bottom(level_manager.get_camera_cap_bottom())
	
	#camera_2d.global_position = Vector2(0, -100)
	#await get_tree().process_frame
	camera_2d.global_position = Vector2.ZERO
	
	# slime guide
	slime_guide.queue_reset()
	
	# killzone
	kill_zone.position.y = level_manager.get_camera_cap_bottom()

func flag_capture() -> void:
	next_level()

func collect_slime() -> void:
	slime_factory.add_slime()
	
func get_slime_count() -> int:
	return slime_guide.get_slime_count()
	
func player_died() -> void:
	player.reset()

func reset() -> void:
	player.reset()
	
func get_level_num() -> int:
	return level_manager.get_level_num()

func get_player() -> Player:
	return $Player

func _on_level_manager_camera_expanded_down(down: int) -> void:
	camera_2d.limit_bottom_target = down

func _on_level_manager_camera_expanded_left(left: int) -> void:
	camera_2d.limit_left_target = left

func _on_level_manager_camera_expanded_right(right: int) -> void:
	camera_2d.limit_right_target = right

func _on_level_manager_camera_expanded_up(up: int) -> void:
	camera_2d.limit_top_target = up

func _on_level_manager_found_easter(idx: int) -> void:
	print('yay')
