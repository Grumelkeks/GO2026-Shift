class_name TimingBar extends TextureProgressBar

var tween: Tween

func activate(duration: float = 0.8) -> void:
	if duration <= 0.0:
		modulate = Color(1.0, 1.0, 1.0, 1.0)
		return
	
	_reset_tween()
	tween.tween_property(self, "modulate", Color(1.0, 1.0, 1.0, 1.0), duration)

func deactivate(duration: float = 0.0) -> void:
	if duration <= 0.0:
		modulate = Color(1.0, 1.0, 1.0, 0.0)
		return
	
	_reset_tween()
	tween.tween_property(self, "modulate", Color(1.0, 1.0, 1.0, 0.0), duration)

func _reset_tween() -> void:
	if tween:
		tween.kill()
	tween = create_tween().set_ease(Tween.EASE_IN_OUT).set_trans(Tween.TRANS_CIRC)
