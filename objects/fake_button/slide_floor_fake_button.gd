@tool
class_name SlideFloorFakeButton extends FakeButton

signal move_direction(dir: SlidingFloorTileMapLayer.DIRS)
signal move_ghost_direction(dir: SlidingFloorTileMapLayer.DIRS)
signal move_completed()

@export var drag_distance: float = 8.0

@onready var ghost_label: Label = %GhostLabel

var pressed_pos: Vector2 = Vector2.ZERO
var ghost_running: bool = false

func _input(event: InputEvent) -> void:
	if event is InputEventMouseMotion and pressed_pos and not ghost_running:
		var movement: Vector2 = pressed_pos - to_local(MouseManager.fake_cursor.get_pos())
		if abs(movement.y) > abs(movement.x) and abs(movement.y) > drag_distance:
			if sign(movement.y) == 1:
				move_ghost_direction.emit(SlidingFloorTileMapLayer.DIRS.Up)
			else:
				move_ghost_direction.emit(SlidingFloorTileMapLayer.DIRS.Down)
		elif abs(movement.x) > drag_distance:
			if sign(movement.x) == 1:
				move_ghost_direction.emit(SlidingFloorTileMapLayer.DIRS.Left)
			else:
				move_ghost_direction.emit(SlidingFloorTileMapLayer.DIRS.Right)
		else:
			set_ghost_pos(Vector2.ZERO, 0.05)

func set_pos(pos: Vector2, duration: float = 0.0) -> void:
	if duration <= 0:
		position = pos
		ghost_label.offset_transform_position = Vector2(0, 0)
	else:
		var tween: Tween = create_tween().set_ease(Tween.EASE_IN_OUT).set_trans(Tween.TRANS_CUBIC)
		tween.tween_property(self, "position", pos, duration)
		tween.parallel().tween_property(ghost_label, "offset_transform_position", Vector2(0.0, 0.0), duration)
		tween.finished.connect(func(): move_completed.emit())

func set_ghost_pos(pos: Vector2, duration: float = 0.0) -> void:
	ghost_running = true
	if duration <= 0:
		ghost_label.offset_transform_position = pos
	else:
		var tween: Tween = create_tween().set_ease(Tween.EASE_IN_OUT).set_trans(Tween.TRANS_CUBIC)
		tween.parallel().tween_property(ghost_label, "offset_transform_position", pos, duration)
		await tween.finished
	ghost_running = false

func _pressed() -> void:
	pressed_pos = to_local(MouseManager.fake_cursor.get_pos())
	super()

func _released() -> void:
	var movement: Vector2 = pressed_pos - to_local(MouseManager.fake_cursor.get_pos())
	pressed_pos = Vector2.ZERO
	if abs(movement.y) > abs(movement.x) and abs(movement.y) > drag_distance:
		if sign(movement.y) == 1:
			move_direction.emit(SlidingFloorTileMapLayer.DIRS.Up)
		else:
			move_direction.emit(SlidingFloorTileMapLayer.DIRS.Down)
	elif abs(movement.x)  > drag_distance:
		if sign(movement.x) == 1:
			move_direction.emit(SlidingFloorTileMapLayer.DIRS.Left)
		else:
			move_direction.emit(SlidingFloorTileMapLayer.DIRS.Right)
	super()
