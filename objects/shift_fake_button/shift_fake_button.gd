@tool
class_name ShiftFakeButton extends FakeButton

signal front_pressed
signal back_pressed

@onready var sprite_2d_2: Sprite2D = %Sprite2D2

var phase_x: float = 0.0:
	set(new_phase):
		phase_x = new_phase
		if sprite_2d and sprite_2d_2:
			sprite_2d_2.material.set_shader_parameter("phase_x", phase_x)

var phase_y: float = 0.0:
	set(new_phase):
		phase_y = new_phase
		if sprite_2d and sprite_2d_2:
			sprite_2d_2.material.set_shader_parameter("phase_y", phase_y)

func _ready() -> void:
	pressed.connect(on_pressed)
	sprite_2d_2.material.set_shader_parameter("phase_x", phase_x)
	sprite_2d_2.material.set_shader_parameter("phase_y", phase_y)

func on_pressed() -> void:
	if phase_x >= 0.9 or phase_y >= 0.9:
		back_pressed.emit()
	elif phase_x >= 0.9 and phase_y >= 0.9 or phase_x <= 0.1 and phase_y <= 0.1:
		front_pressed.emit()
		
