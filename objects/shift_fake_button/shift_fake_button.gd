@tool
class_name ShiftFakeButton extends FakeButton

signal front_pressed
signal back_pressed

@export var min_phase: float = 0.2
@export var max_phase: float = 0.75

@onready var sprite_2d_2: Sprite2D = %Sprite2D2

enum SIDE {
	Front,
	Back,
	None
}

var active_side: SIDE = SIDE.None
var phase_x: float = 0.0:
	set(new_phase):
		if new_phase == phase_x:
			return
		phase_x = new_phase
		check_active()
		if button_sprite_2d and sprite_2d_2:
			sprite_2d_2.material.set_shader_parameter("phase_x", phase_x)
var phase_y: float = 0.0:
	set(new_phase):
		if new_phase == phase_y:
			return
		phase_y = new_phase
		check_active()
		if button_sprite_2d and sprite_2d_2:
			sprite_2d_2.material.set_shader_parameter("phase_y", phase_y)

func _ready() -> void:
	super()
	pressed.connect(on_pressed)
	sprite_2d_2.material.set_shader_parameter("phase_x", phase_x)
	sprite_2d_2.material.set_shader_parameter("phase_y", phase_y)

func on_pressed() -> void:
	match active_side:
		SIDE.Front:
			front_pressed.emit()
		SIDE.Back:
			back_pressed.emit()
		SIDE.None:
			return

func check_active() -> void:
	if (phase_x >= max_phase and phase_y >= max_phase) or (phase_x <= min_phase and phase_y <= min_phase): 
		active_side = SIDE.Front
	elif (phase_x >= max_phase and phase_y <= min_phase) or (phase_y >= max_phase and phase_x <= min_phase):
		active_side = SIDE.Back
	else:
		active_side = SIDE.None
		
func on_body_entered(body: Node2D) -> void:
	var fake_cursor : FakeCursor = body as FakeCursor
	if fake_cursor and active_side != SIDE.None:
		mouse_state = MOUSE_STATES.Hovered
	entered.emit()

func on_body_exited(body: Node2D) -> void:
	var fake_cursor : FakeCursor = body as FakeCursor
	if fake_cursor and active_side != SIDE.None:
		mouse_state = MOUSE_STATES.Normal
	exited.emit()
