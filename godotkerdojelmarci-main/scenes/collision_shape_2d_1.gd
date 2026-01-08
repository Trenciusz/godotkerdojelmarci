extends CollisionShape2D

@onready var collision_shape_2d_1: CollisionShape2D = $"."
@onready var timer: Timer = $Timer

# Called when the node enters the scene tree for the first time.
func _physics_process(delta: float) -> void:
	if Input.is_action_just_pressed("down"):
		collision_shape_2d_1.disabled = true
		$Timer.start()
		
func _on_timer_timeout() -> void:
	collision_shape_2d_1.disabled = false
