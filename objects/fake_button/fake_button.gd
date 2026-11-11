@tool
class_name FakeButton extends FakeMouseDetectionArea

signal pressed
signal released

@export var texture: Texture2D:
	set(new_texture):
		texture = new_texture
		if Engine.is_editor_hint():
			sprite_2d.texture = texture

@onready var sprite_2d: Sprite2D = %Sprite2D

func _ready() -> void:
	super()
	sprite_2d.texture = texture

func set_mouse_state(new_state: MOUSE_STATES) -> void:
	mouse_state = new_state
	sprite_2d.frame = mouse_state

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("left_mouse") and mouse_state == MOUSE_STATES.Hovered:
		pressed.emit()
	if event.is_action_released("left_mouse"):
		released.emit()
