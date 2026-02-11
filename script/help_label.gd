extends Label
class_name HelpLabel


@export var mola: float = 8

var player: Player

func _ready() -> void:
	player = Global.game.player

	horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	vertical_alignment = VERTICAL_ALIGNMENT_CENTER

	
func _process(delta: float) -> void:
	var center_position := global_position + size / 2
	var dist := (player.global_position - center_position).length()
	var adjusted: float = 1 - max(0, 0.00001 * mola * dist * dist - 2)
	modulate = Color(1,1,1,adjusted)
