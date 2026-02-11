extends CharacterBody2D
class_name Slime

#@export var num: int = 1
var num: int = 1
@export var guide: SlimeGuide

var target_position: Vector2 = Vector2.ZERO
var before_target: Vector2 = Vector2.ZERO
var idx := 0

func _ready() -> void:
	num = guide.register_slime()
	guide.reset_idx.connect(_on_reset_idx)

func _process(delta: float) -> void:
	var idxttt := guide.get_general_idx(num)
	target_position = guide.get_position(idx)
	
	position += (target_position - position) / 3
	
	if not is_on_floor_manual():
		if guide.is_player_moving():
			before_target = target_position
			return
			
		idx = max(0, idx - 1)
		before_target = target_position
		
		return
	
	idx = clamp(idx + 1, 0, idxttt)
	before_target = target_position
		

func is_on_floor_manual() -> bool:
	var coll := move_and_collide(Vector2(0, 2), true)
	return coll != null
	
func _on_reset_idx() -> void:
	idx = 0
