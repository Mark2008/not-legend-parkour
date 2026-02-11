extends CharacterBody2D
class_name Slime

@export var num: int = 1
@export var guide: SlimeGuide

var target_position: Vector2 = Vector2.ZERO

func _process(delta: float) -> void:
	var idx := guide.get_general_idx(num)
	target_position = guide.get_position(idx)
	
	position += (target_position - position) / 5
