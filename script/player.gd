extends CharacterBody2D
class_name Player

const MOVE_SPEED := 2000.0
const JUMP_STRENGTH := 400.0

var jump_count := 0


@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var jump_sound: AudioStreamPlayer = $JumpSound
@onready var slain_sound: AudioStreamPlayer = $SlainSound


func _physics_process(delta: float) -> void:
	var mv := Input.get_axis("move_left", "move_right")
	
	if is_on_floor():
		velocity.x *= exp(-delta) * 0.95
		jump_count = 0
	else:
		mv = 0
	
	if mv != 0:
		animated_sprite_2d.play("run")
		animated_sprite_2d.flip_h = mv < 0
		
		velocity.x += mv * MOVE_SPEED * delta
	else:
		if is_on_floor():
			animated_sprite_2d.play("idle")
		else:
			animated_sprite_2d.play("jump")

	if Input.is_action_just_pressed("jump") and jump_count < 2:
		velocity.y = -JUMP_STRENGTH
		jump_count += 1
		jump_sound.play(0.1)
		
	velocity += get_gravity() * delta
	
	var x_magnitude : float = abs(velocity.x)
	
	move_and_slide()


	# 충돌 체크
	for i in range(get_slide_collision_count()):
		var col = get_slide_collision(i)
		# 수직 벽이면 튕기게
		if abs(col.get_normal().x) > 0.8 :  # 벽이 좌우
			velocity.x = x_magnitude * col.get_normal().x * 0.5
			#
			#velocity.x = -velocity.x * -0.8


func reset() -> void:
	position = Vector2.ZERO
	slain_sound.play(0.3)


func _on_kill_checker_area_entered(area: Area2D) -> void:
	reset()
