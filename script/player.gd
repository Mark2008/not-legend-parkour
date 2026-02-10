extends CharacterBody2D
class_name Player

const MOVE_SPEED := 1500.0
const JUMP_STRENGTH := 400.0

var jump_count := 0



@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var jump_sound: AudioStreamPlayer = $JumpSound
@onready var slain_sound: AudioStreamPlayer = $SlainSound

# collision
var last_coll_left := false
var last_coll_right := false
var last_coll_up := false
var last_coll_down := false


func _physics_process(delta: float) -> void:
	var mv := Input.get_axis("move_left", "move_right")
	
	if is_on_floor_manual():
		velocity.x *= exp(-delta) * 0.95
		jump_count = 0
	else:
		mv = 0
	
	if mv != 0:
		animated_sprite_2d.play("run")
		animated_sprite_2d.flip_h = mv < 0
		
		velocity.x += mv * MOVE_SPEED * delta
	else:
		if is_on_floor_manual():
			animated_sprite_2d.play("idle")
		else:
			animated_sprite_2d.play("jump")

	if Input.is_action_just_pressed("jump") and jump_count < 2:
		velocity.y = -JUMP_STRENGTH
		jump_count += 1
		jump_sound.play(0.1)
		
	velocity += get_gravity() * delta
	
	var x_magnitude : float = abs(velocity.x)
	
	# one way collision (manual)
	collision_mask = 2  # just a normal solid wall
	if velocity.x > 0:
		collision_mask |= Global.ONEWAY_COLLISION_RIGHT
	else:
		collision_mask |= Global.ONEWAY_COLLISION_LEFT
		
	if move_and_collide(Vector2(velocity.x * delta, 0)) != null:
		velocity.x = 0
	
	if velocity.y > 0:
		collision_mask |= Global.ONEWAY_COLLISION_DOWN
	else:
		collision_mask |= Global.ONEWAY_COLLISION_UP
	
	if move_and_collide(Vector2(0, velocity.y * delta)) != null:
		velocity.y = 0
	
	# one way collision prepare
	collision_mask = Global.ONEWAY_COLLISION_LEFT
	last_coll_left = move_and_collide(Vector2.ZERO) != null
	
	collision_mask = Global.ONEWAY_COLLISION_RIGHT
	last_coll_right = move_and_collide(Vector2.ZERO) != null
	
	collision_mask = Global.ONEWAY_COLLISION_UP
	last_coll_up = move_and_collide(Vector2.ZERO) != null

	collision_mask = Global.ONEWAY_COLLISION_DOWN
	last_coll_down = move_and_collide(Vector2.ZERO) != null

	# wall collision
	for i in range(get_slide_collision_count()):
		var col = get_slide_collision(i)
		
		if abs(col.get_normal().x) > 0.8 :
			velocity.x = x_magnitude * col.get_normal().x * 0.5


func is_on_floor_manual() -> bool:
	print(move_and_collide(Vector2(0, 20), true) != null)
	return move_and_collide(Vector2(0, 20), true) != null

func reset() -> void:
	position = Vector2.ZERO
	slain_sound.play(0.3)


func _on_kill_checker_area_entered(_area: Area2D) -> void:
	reset()
