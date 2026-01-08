extends CanvasLayer

@onready var bottles_label: Label = $Label
@onready var message_label: Label = $MessageLabel

var _message_timer: float = 0.0


func _ready() -> void:
	# induláskor biztos üres legyen az üzenet
	message_label.text = ""


# Üvegszámláló frissítése
func set_bottles(count: int) -> void:
	var forint := count * 50
	bottles_label.text = "Üvegek: %d  |  Forint: %d" % [count, forint]


# Ideiglenes üzenet megjelenítése a HUD-on
func show_message(text: String, seconds: float = 2.0) -> void:
	message_label.text = text
	_message_timer = seconds


func _process(delta: float) -> void:
	if _message_timer > 0.0:
		_message_timer -= delta
		if _message_timer <= 0.0:
			message_label.text = ""
