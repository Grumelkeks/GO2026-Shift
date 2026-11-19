class_name TodoLabel extends RichTextLabel

var tween: Tween

func animate(duration: float) -> void:
	_reset_tween()
	visible_ratio = 0.0
	tween.tween_property(self, "visible_ratio", 1.0, duration)
	# Maybe play sound here while writting new task

func _reset_tween() -> void:
	if tween:
		tween.kill()
	tween = create_tween().set_ease(Tween.EASE_IN_OUT).set_trans(Tween.TRANS_LINEAR)
