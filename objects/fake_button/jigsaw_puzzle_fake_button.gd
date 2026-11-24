@tool
class_name JigsawPuzzleFakeButton extends FakeButton

signal move_done(pos: Vector2)

@export var goal_pos: Vector2i

# Is it Martin Held?
var held: bool = false
var pressed_pos: Vector2 = Vector2.ZERO

func _process(_delta: float) -> void:
	if pressed_pos != Vector2.ZERO:
		global_position = pressed_pos + MouseManager.fake_cursor.get_pos()

func _pressed() -> void:
	move_to_top()
	pressed_pos = global_position - MouseManager.fake_cursor.get_pos()
	held = true
	super()

func _released() -> void:
	print("Here")
	move_done.emit(position)
	pressed_pos = Vector2(0.0, 0.0)
	held = false
	super()

func move_to_top() -> void:
	var parent: Node = get_parent()
	parent.move_child(self, parent.get_child_count() - 1)
