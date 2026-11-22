extends Label

func _process(_delta):
	text = "FPS: %d\nSIZE: %s" % [Engine.get_frames_per_second(), DisplayServer.window_get_size()]
