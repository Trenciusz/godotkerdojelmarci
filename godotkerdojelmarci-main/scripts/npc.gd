extends Area2D

@export var required_bottles := 8
@export var end_scene_path := "res://scenes/homeless.tscn"  # EZ LÉTEZIK nálad a zipben

var player_ref: Player = null

func _ready() -> void:
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)

func _on_body_entered(body) -> void:
	if body is Player:
		player_ref = body

func _on_body_exited(body) -> void:
	if body == player_ref:
		player_ref = null

func _process(delta: float) -> void:
	if player_ref == null:
		return

	if Input.is_action_just_pressed("interact"):
		var hud = get_tree().get_first_node_in_group("hud")
		if hud == null:
			print("HIBA: HUD nincs 'hud' groupban!")
			return

		if player_ref.bottles >= required_bottles:
			hud.show_message("Vége a játéknak!", 2.0)
			await get_tree().create_timer(2.0).timeout
			get_tree().change_scene_to_file(end_scene_path)
		else:
			hud.show_message("Nincs elég üveg! (%d/%d)" % [player_ref.bottles, required_bottles], 2.5)
