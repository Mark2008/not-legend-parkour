extends Area2D

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D

func _ready() -> void:
	animated_sprite_2d.play("default")


func _on_body_entered(_body: Node2D) -> void:
	Global.game.flag_capture()
