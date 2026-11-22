extends Node2D

@onready var fake_cursor: FakeCursor = %FakeCursor

func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("esc"):
		if Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
			Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
		elif Input.mouse_mode == Input.MOUSE_MODE_VISIBLE:
			Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	if event.is_action_pressed("left_mouse"):
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

func change_sensitivity(new_sens: float) -> void:
	fake_cursor.sensitivity = remap(new_sens, 0.0, 1.0, 0.1, 8.0)

func enable_cursor_big_shape() -> void:
	fake_cursor.enable_big_shape()

func disable_cursor_big_shape() -> void:
	fake_cursor.disable_big_shape()
