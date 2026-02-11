extends Node2D
class_name SlimeFactory

@onready var slime_guide: SlimeGuide = $SlimeGuide

@onready var slime_scene := preload("res://scene/slime.tscn")

func add_slime() -> void:
	var slime := slime_scene.instantiate() as Slime
	slime.guide = slime_guide
	call_deferred("add_child", slime)
