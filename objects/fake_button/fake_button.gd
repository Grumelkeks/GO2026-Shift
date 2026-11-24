@tool
class_name FakeButton extends FakeMouseDetectionArea

signal pressed
signal released

@export var button_texture: Texture2D:
	set(new_texture):
		button_texture = new_texture
		if Engine.is_editor_hint() and button_sprite_2d:
			button_sprite_2d.texture = button_texture

@onready var button_sprite_2d: Sprite2D = %ButtonSprite2D

func _ready() -> void:
	super()
	if button_texture:
		button_sprite_2d.texture = button_texture

func set_mouse_state(new_state: MOUSE_STATES) -> void:
	mouse_state = new_state
	button_sprite_2d.frame = mouse_state

func _pressed() -> void:
	pressed.emit()

func _released() -> void:
	released.emit()

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("left_mouse") and mouse_state == MOUSE_STATES.Hovered:
		get_viewport().set_input_as_handled()
		_pressed()
	if event.is_action_released("left_mouse"):
		_released()
