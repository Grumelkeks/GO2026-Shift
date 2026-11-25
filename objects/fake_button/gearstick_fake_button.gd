@tool
class_name GearstickFakeButton extends FakeButton

signal movement_position(pos: Vector2)

var old_pos: Vector2 = Vector2.ZERO
var pressed_pos: Vector2 = Vector2.ZERO
var active: bool = true:
	set(new_value):
		active = new_value
		force_release()

func _process(_delta: float) -> void:
	if pressed_pos != Vector2.ZERO:
		var current_pos = pressed_pos + MouseManager.fake_cursor.get_pos()
		if current_pos != old_pos:
			movement_position.emit(current_pos)
		old_pos = current_pos

func _pressed() -> void:
	if not active:
		return
	scale_up()
	pressed_pos = global_position - MouseManager.fake_cursor.get_pos()
	super()

func _released() -> void:
	if not active:
		return
	scale_down()
	pressed_pos = Vector2(0.0, 0.0)
	super()

func force_release() -> void:
	scale_down()
	pressed_pos = Vector2(0.0, 0.0)
	held = false
	released.emit()

func scale_up() -> void:
	var tween: Tween = create_tween().set_ease(Tween.EASE_IN_OUT).set_trans(Tween.TRANS_CUBIC)
	tween.tween_property(self, "scale", Vector2(1.1, 1.1), 0.2)

func scale_down() -> void:
	var tween: Tween = create_tween().set_ease(Tween.EASE_IN_OUT).set_trans(Tween.TRANS_CUBIC)
	tween.tween_property(self, "scale", Vector2(1.0, 1.0), 0.2)

func set_pos(pos: Vector2, duration: float = 0.0) -> void:
	if duration <= 0.0:
		position = pos
	else:
		var tween: Tween = create_tween().set_ease(Tween.EASE_IN_OUT).set_trans(Tween.TRANS_CUBIC)
		tween.tween_property(self, "position", pos, duration)
	
