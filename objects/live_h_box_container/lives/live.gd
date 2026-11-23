class_name Live extends TextureRect

var healthy: bool = true

var tween: Tween

func _ready() -> void:
	material.set_shader_parameter("amount", 0.0)

func damage() -> void:
	healthy = false
	if material:
		var tween := create_tween()
		tween.tween_method(
			func(value: float): material.set_shader_parameter("amount", value),
			0.0,
			1.0,
			0.5
		)
