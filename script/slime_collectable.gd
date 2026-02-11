extends Area2D

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D

func _process(delta: float) -> void:
	var player_position := Global.game.get_player().position
	animated_sprite_2d.flip_h = position.x < player_position.x

func _on_body_entered(_body: Node2D) -> void:
	Global.game.collect_slime()
	queue_free()
