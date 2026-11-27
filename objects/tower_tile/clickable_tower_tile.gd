class_name ClickableTowerTile extends NinePatchRect

signal pressed

@onready var fake_button: FakeButton = %FakeButton
@onready var collision_shape_2d: CollisionShape2D = %CollisionShape2D
@onready var label: Label = %Label

var active: bool = true

func _ready() -> void:
	fake_button.entered.connect(on_button_entered)
	fake_button.exited.connect(on_button_exited)
	fake_button.pressed.connect(on_fake_button_pressed)
	resized.connect(_fit_collision)

func set_text(text: String) -> void:
	label.text = text

func _fit_collision() -> void:
	collision_shape_2d.shape.size = size
	collision_shape_2d.position = size/2

func activate() -> void:
	active = true

func deactivate() -> void:
	active = false

func on_button_entered() -> void:
	texture.region.position.y = 16

func on_button_exited() -> void:
	texture.region.position.y = 0

func on_fake_button_pressed() -> void:
	if not active:
		return
	
	pressed.emit()
