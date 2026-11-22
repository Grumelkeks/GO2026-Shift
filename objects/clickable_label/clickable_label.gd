class_name ClickableLabel extends Label

signal start_game(name: String)

@onready var fake_button: FakeButton = %FakeButton
@onready var collision_shape_2d: CollisionShape2D = %CollisionShape2D

var active: bool = false

func _ready() -> void:
	fake_button.pressed.connect(on_fake_button_pressed)
	resized.connect(_fit_collision)

func set_clickable_text(new_text: String) -> void:
	text = new_text
	reset_size()

func _fit_collision() -> void:
	collision_shape_2d.shape.size = size
	collision_shape_2d.position = size/2

func activate() -> void:
	active = true

func on_fake_button_pressed() -> void:
	if not active:
		return
	
	start_game.emit(text)
