extends Node
class_name SlimeGuide

signal reset_idx

@export var record_gap_count: int = 50
@export var record_dist: float = 0.01

class PlayerRecord extends RefCounted:
	var position: Vector2
	var flip_h: bool

var player_frame_queue: Array[PlayerRecord] = []
var slime_count := 0
var player_moving := false

func _ready() -> void:
	queue_reset()

func _process(_delta: float) -> void:
	var player := Global.game.get_player()
	var player_position := player.global_position
	var last_position: Vector2 = player_frame_queue.front().position
	
	player_moving = (player_position - last_position).length() >= record_dist
	if player_moving:
		add_frame(player)
		
	
func add_frame(player: Player) -> void:
	var record := PlayerRecord.new()
	record.position = player.position
	record.flip_h = player.get_flip_h()
	
	player_frame_queue.push_front(record)
	
	var queue_size := record_gap_count * slime_count + 2
	if queue_size < player_frame_queue.size():
		player_frame_queue.pop_back()

func register_slime() -> int:
	slime_count += 1
	return slime_count

func queue_reset() -> void:
	player_frame_queue.clear()
	add_frame(Global.game.get_player())
	reset_idx.emit()

func get_slime_count() -> int:
	return slime_count

func is_player_moving() -> bool:
	return player_moving

func get_general_idx(num: int) -> int:
	return min(player_frame_queue.size() - 1, num * record_gap_count)

func get_record(idx: int) -> PlayerRecord:
	return player_frame_queue[idx]
	
func get_position(idx: int) -> Vector2:
	return get_record(idx).position
	
func get_flip_h(idx: int) -> bool:
	return get_record(idx).flip_h
