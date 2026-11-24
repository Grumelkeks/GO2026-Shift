extends CanvasLayer

@onready var crt_error_shader: ColorRect = %CRTErrorShader

func activate_error() -> void:
	crt_error_shader.material.set_shader_parameter("active", true)
	SoundManager.play_glitch()

func deactivate_error() -> void:
	crt_error_shader.material.set_shader_parameter("active", false)
	SoundManager.stop_glitch()
