extends Node2D

signal active_changed(active: bool)

@onready var fake_cursor: FakeCursor = %FakeCursor

var active: bool = false:
	set(new_value):
		active = new_value
		active_changed.emit(active)
		if active:
			fake_cursor.enable()
		else:
			fake_cursor.disable()

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("esc") and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		active = false
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	if event.is_action_pressed("left_mouse") and Input.mouse_mode == Input.MOUSE_MODE_VISIBLE:
		print("Here")
		active = true
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

func change_sensitivity(new_sens: float) -> void:
	fake_cursor.sensitivity = remap(new_sens, 0.0, 1.0, 0.1, 8.0)

func enable_cursor_big_shape() -> void:
	fake_cursor.enable_big_shape()

func disable_cursor_big_shape() -> void:
	fake_cursor.disable_big_shape()
