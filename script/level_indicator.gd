extends Control
class_name LevelIndicator

@onready var lvl: Label = $PanelContainer/MarginContainer/VBoxContainer/Lvl
@onready var title: Label = $PanelContainer/MarginContainer/VBoxContainer/Title
@onready var animation_player: AnimationPlayer = $AnimationPlayer


func _ready() -> void:
	lvl.visible = false
	title.visible = false 

func present(_lvl: int, _title: String) -> void:
	lvl.text = "level " + str(_lvl)
	title.text = _title
	animation_player.play("new_animation")
	
	
