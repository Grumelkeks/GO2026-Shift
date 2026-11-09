class_name FakeButton extends Area2D

signal pressed

@onready var sprite_2d: Sprite2D = %Sprite2D

enum MOUSE_STATES {
	Normal,
	Hovered
}

var mouse_state: MOUSE_STATES = MOUSE_STATES.Normal:
	set(new_state):
		mouse_state = new_state
		sprite_2d.frame = mouse_state

func _ready() -> void:
	body_entered.connect(on_body_entered)
	body_exited.connect(on_body_exited)

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("left_mouse") and mouse_state == MOUSE_STATES.Hovered:
		pressed.emit()

func on_body_entered(body: Node2D) -> void:
	var fake_cursor : FakeCursor = body as FakeCursor
	if fake_cursor:
		mouse_state = MOUSE_STATES.Hovered

func on_body_exited(body: Node2D) -> void:
	var fake_cursor : FakeCursor = body as FakeCursor
	if fake_cursor:
		mouse_state = MOUSE_STATES.Normal
