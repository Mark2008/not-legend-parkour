extends Node2D
class_name Level


@export var title: String

@export_group("camera_cap")
@export var camera_cap_bottom: int = 99999999
@export var camera_cap_left: int = -99999999
@export var camera_cap_right: int = 99999999
@export var camera_cap_top: int = -99999999

@export var tile_map_layer: TileMapLayer

func get_used_rect() -> Rect2i:
	return tile_map_layer.get_used_rect()
	
func _ready() -> void:
	if tile_map_layer == null:
		tile_map_layer = $TileMapLayer
