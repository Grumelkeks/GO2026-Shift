@tool
class_name ShiftFakeButton extends FakeButton

@onready var sprite_2d_2: Sprite2D = %Sprite2D2

var phase: float = 0.0:
	set(new_phase):
		phase = new_phase
		if sprite_2d and sprite_2d_2:
			sprite_2d.material.set_shader_parameter("phase", phase)
			sprite_2d_2.material.set_shader_parameter("phase", phase)

func _ready() -> void:
	sprite_2d.material.set_shader_parameter("phase", phase)
	sprite_2d_2.material.set_shader_parameter("phase", phase)
