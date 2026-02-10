extends Area2D
class_name KillZone


func _ready() -> void:
	body_entered.connect(_on_body_entered)
	collision_layer = 0
	collision_mask = 4
	

func _on_body_entered(_body: Node2D) -> void:
	var game = get_tree().root.get_child(0) as Game
	game.player_died()
