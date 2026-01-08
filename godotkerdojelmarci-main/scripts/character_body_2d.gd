extends CharacterBody2D
class_name Player

const SPEED = 200.0
const JUMP_VELOCITY = -300.0

@export var fall_limit := 1200.0 # ha ez alá esel (Y), respawn
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D

var bottles := 0
var spawn_pos: Vector2


func _ready() -> void:
	spawn_pos = global_position


func _physics_process(delta: float) -> void:
	# Leesés ellenőrzés (collisiontől független)
	if global_position.y > fall_limit:
		respawn()
		return

	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
		animated_sprite_2d.animation = "jump"

	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Movement
	var direction := Input.get_axis("left", "right")
	if direction:
		velocity.x = direction * SPEED
		animated_sprite_2d.animation = "run"
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		animated_sprite_2d.animation = "idle"

	if direction == 1:
		animated_sprite_2d.flip_h = false
	elif direction == -1:
		animated_sprite_2d.flip_h = true

	move_and_slide()


func respawn() -> void:
	global_position = spawn_pos
	velocity = Vector2.ZERO


func collect_bottle() -> void:
	bottles += 1
	if hud:
		hud.set_bottles(bottles)
	print("Üvegek:", bottles)
@onready var hud = get_tree().get_first_node_in_group("hud")
