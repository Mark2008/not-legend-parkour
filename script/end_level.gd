extends Level

@onready var label_2: Label = $Label2

func _ready() -> void:
	super._ready()
	label_2.text = "slime collected: (" + str(Global.game.get_slime_count()) + "/??)"
