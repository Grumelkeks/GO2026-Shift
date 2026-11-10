class_name FakeCursorSpawnMarker extends Marker2D

func _ready() -> void:
	MouseManager.fake_cursor.set_pos(global_position)

func set_pos(pos: Vector2) -> void:
	global_position = pos
	MouseManager.fake_cursor.set_pos(global_position)
