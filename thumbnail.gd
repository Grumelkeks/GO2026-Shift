extends TextureRect

func _ready() -> void:
	await RenderingServer.frame_post_draw
	
	var viewport := get_viewport()
	var texture := viewport.get_texture()
	var image := texture.get_image()
	
	image.save_png("res://thumbnail_screenshot.png")
