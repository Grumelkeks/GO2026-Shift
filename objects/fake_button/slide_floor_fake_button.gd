@tool
class_name SlideFloorFakeButton extends FakeButton

signal move_direction(dir: SlidingFloorTileMapLayer.DIRS)
signal move_completed()

var pressed_pos: Vector2 = Vector2.ZERO

func set_pos(pos: Vector2, duration: float = 0.0) -> void:
	if duration <= 0:
		position = pos
	else:
		var tween: Tween = create_tween().set_ease(Tween.EASE_IN_OUT).set_trans(Tween.TRANS_CUBIC)
		tween.tween_property(self, "position", pos, duration)
		tween.finished.connect(func(): move_completed.emit())

func _pressed() -> void:
	pressed_pos = to_local(MouseManager.fake_cursor.get_pos())
	super()

func _released() -> void:
	var movement: Vector2 = pressed_pos - to_local(MouseManager.fake_cursor.get_pos())
	if abs(movement.y) > abs(movement.x):
		if sign(movement.y) == 1:
			move_direction.emit(SlidingFloorTileMapLayer.DIRS.Up)
		else:
			move_direction.emit(SlidingFloorTileMapLayer.DIRS.Down)
	else:
		if sign(movement.x) == 1:
			move_direction.emit(SlidingFloorTileMapLayer.DIRS.Left)
		else:
			move_direction.emit(SlidingFloorTileMapLayer.DIRS.Right)
	super()
