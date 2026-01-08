extends Area2D

var player_inside := false
var player_ref: Player = null



func _ready():
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)

func _on_body_entered(body):
	if not (body is Player):
		return

	player_inside = true
	player_ref = body

func _on_body_exited(body):
	if body == player_ref:
		player_inside = false
		player_ref = null

func _process(delta):
	if player_inside and Input.is_action_just_pressed("interact"):
		player_ref.collect_bottle()
		queue_free()
