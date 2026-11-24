class_name FakeMouseDetectionArea extends Area2D

signal entered
signal exited

enum MOUSE_STATES {
	Normal,
	Hovered
}

var area_active: bool = true:
	set(new_value):
		area_active = new_value
		if not area_active:
			force_exit()

var mouse_state: MOUSE_STATES = MOUSE_STATES.Normal:
	set = set_mouse_state

func set_mouse_state(new_state: MOUSE_STATES) -> void:
	mouse_state = new_state

func _ready() -> void:
	body_entered.connect(on_body_entered)
	body_exited.connect(on_body_exited)

func on_body_entered(body: Node2D) -> void:
	if not area_active:
		return
	var fake_cursor : FakeCursor = body as FakeCursor
	if fake_cursor:
		mouse_state = MOUSE_STATES.Hovered
	entered.emit()

func on_body_exited(body: Node2D) -> void:
	if not area_active:
		return
	var fake_cursor : FakeCursor = body as FakeCursor
	if fake_cursor:
		mouse_state = MOUSE_STATES.Normal
	exited.emit()

func force_exit() -> void:
	mouse_state = MOUSE_STATES.Normal
	exited.emit()
