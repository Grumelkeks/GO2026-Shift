class_name AppPopUpWindow extends PopUpWindow

@onready var top_bar_button: FakeButton = %TopBarButton

var pressed_pos: Vector2 = Vector2.ZERO

func _ready() -> void:	
	scale = Vector2(0.0, 0.0)
	
	top_bar_button.pressed.connect(_top_bar_pressed)
	top_bar_button.released.connect(_top_bar_released)

func _process(_delta: float) -> void:
	if pressed_pos != Vector2.ZERO:
		global_position = pressed_pos + MouseManager.fake_cursor.get_pos()

func _top_bar_pressed() -> void:
	move_to_top()
	pressed_pos = global_position - MouseManager.fake_cursor.get_pos()

func _top_bar_released() -> void:
	pressed_pos = Vector2.ZERO

func open(data: String = "", duration: float = 0.4) -> void:
	move_to_top()
	super(data, duration)

func close(duration: float = 0.2) -> void:
	super(duration)

func closed() -> void:
	move_to_bot()
	super()

func move_to_top() -> void:
	var parent: Node = get_parent()
	parent.move_child(self, parent.get_child_count() - 1)

func move_to_bot() -> void:
	var parent: Node = get_parent()
	parent.move_child(self, 0)
