class_name FakeCursorSpawnMarker extends Marker2D

var tween: Tween

func update() -> void:
	_reset_tween()
	tween.tween_property(MouseManager.fake_cursor, "global_position", global_position, 0.05)

func set_pos(pos: Vector2) -> void:
	global_position = pos
	update()

func _reset_tween(ease_type: Tween.EaseType = Tween.EaseType.EASE_IN_OUT, trans_type: Tween.TransitionType = Tween.TransitionType.TRANS_LINEAR) -> void:
	if tween:
		tween.kill()
	tween = create_tween().set_ease(ease_type).set_trans(trans_type)
