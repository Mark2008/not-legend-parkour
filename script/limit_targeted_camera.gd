extends Camera2D
class_name LimitTargetedCamera2D


@export var limit_left_target: float = -10000000
@export var limit_right_target: float = 10000000
@export var limit_top_target: float = -10000000
@export var limit_bottom_target: float = 10000000

@export var limit_target_smoothing: float = 5.0

@export var floated_limit_left: float = 0.0
@export var floated_limit_right: float = 0.0
@export var floated_limit_top: float = 0.0
@export var floated_limit_bottom: float = 0.0

func _process(delta: float) -> void:
	var smooth := exp(-delta) * limit_target_smoothing
	floated_limit_left += (limit_left_target - floated_limit_left) / smooth
	floated_limit_right += (limit_right_target - floated_limit_right) / smooth
	floated_limit_top += (limit_top_target - floated_limit_top) / smooth
	floated_limit_bottom += (limit_bottom_target - floated_limit_bottom) / smooth
	
	limit_left = floated_limit_left
	limit_right = floated_limit_right
	limit_top = floated_limit_top
	limit_bottom = floated_limit_bottom
	
func set_both_left(left: float) -> void:
	limit_left_target = left
	floated_limit_left = left
	
func set_both_right(right: float) -> void:
	limit_right_target = right
	floated_limit_right = right

func set_both_top(top: float) -> void:
	limit_top_target = top
	floated_limit_top = top

func set_both_bottom(bottom: float) -> void:
	limit_bottom_target = bottom
	floated_limit_bottom = bottom
