@tool
class_name JigsawPuzzleFakeButton extends FakeButton

signal move_done(pos: Vector2)

@onready var texture_rect: TextureRect = %TextureRect

var pressed_pos: Vector2 = Vector2.ZERO
var active: bool = true

func _process(_delta: float) -> void:
	if pressed_pos != Vector2.ZERO:
		global_position = pressed_pos + MouseManager.fake_cursor.get_pos()

func _pressed() -> void:
	if not active:
		return
	scale_up()
	move_to_top()
	pressed_pos = global_position - MouseManager.fake_cursor.get_pos()
	super()

func _released() -> void:
	if not active:
		return
	scale_down()
	move_done.emit(position)
	pressed_pos = Vector2(0.0, 0.0)
	super()

func scale_up() -> void:
	var tween: Tween = create_tween().set_ease(Tween.EASE_IN_OUT).set_trans(Tween.TRANS_CUBIC)
	tween.tween_property(self, "scale", Vector2(2.5, 2.5), 0.2)

func scale_down() -> void:
	var tween: Tween = create_tween().set_ease(Tween.EASE_IN_OUT).set_trans(Tween.TRANS_CUBIC)
	tween.tween_property(self, "scale", Vector2(2.0, 2.0), 0.2)

func move_to_top() -> void:
	var parent: Node = get_parent()
	parent.move_child(self, parent.get_child_count() - 1)

func set_pos(pos: Vector2, duration: float = 0.0) -> void:
	if duration <= 0.0:
		position = pos
		return
	
	var tween: Tween = create_tween().set_ease(Tween.EASE_IN_OUT).set_trans(Tween.TRANS_CUBIC)
	tween.tween_property(self, "position", pos, duration)
	area_active = false
