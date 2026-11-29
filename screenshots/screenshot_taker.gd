class_name ScreenshotTaker extends Node

var time: float = 0
var idx: int = 1

func _ready() -> void:
	take_screenshot()

func _physics_process(delta: float) -> void:
	time += delta
	if time >= 2.0:
		return
	await RenderingServer.frame_post_draw
	
	var viewport := get_viewport()
	var texture := viewport.get_texture()
	var image := texture.get_image()
	
	var name: String = "res://screenshots//opening//screenshot_%d.png" % idx
	idx += 1
	image.save_png(name)

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("down_arrow"):
		take_screenshot()

func take_screenshot() -> void:
	await RenderingServer.frame_post_draw
	
	var viewport := get_viewport()
	var texture := viewport.get_texture()
	var image := texture.get_image()
	
	var name: String = "res://screenshots//screenshot_%d.png" % idx
	idx += 1
	image.save_png(name)
