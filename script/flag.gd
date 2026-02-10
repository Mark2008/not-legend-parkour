extends Area2D

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D

func _ready() -> void:
	animated_sprite_2d.play("default")


func _on_body_entered(_body: Node2D) -> void:
	var game = get_tree().root.get_child(0) as Game
	game.flag_capture()
