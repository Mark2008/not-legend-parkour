extends Node2D
class_name Level


@export var title: String

@export var tile_map_layer: TileMapLayer = null
@export var easteregg_tile_map_layers: Array[TileMapLayer] = []

@export_group("camera_cap")
@export var camera_cap_bottom: int = 99999999
@export var camera_cap_left: int = -99999999
@export var camera_cap_right: int = 99999999
@export var camera_cap_top: int = -99999999



func get_used_rect() -> Rect2i:
	return tile_map_layer.get_used_rect()
	
func _ready() -> void:
	if tile_map_layer == null:
		tile_map_layer = $TileMapLayer

func get_easter_rects() -> Array[Rect2i]:
	var rects: Array[Rect2i] = []
	for tile_map in easteregg_tile_map_layers:
		rects.append(tile_map.get_used_rect())
	return rects
