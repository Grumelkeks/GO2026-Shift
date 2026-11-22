extends Label

func _process(_delta):
	text = "FPS: %d\n" % Engine.get_frames_per_second()
