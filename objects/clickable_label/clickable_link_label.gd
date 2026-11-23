class_name ClickableLinkLabel extends ClickableLabel

@export var uri: String = ""

@onready var color_rect: ColorRect = %ColorRect

func _ready() -> void:
	super()
	active = true
	_fit_collision()

func _fit_collision() -> void:
	super()
	color_rect.size = Vector2(size.x, 1.0)
	color_rect.position.y = size.y

func on_fake_button_pressed() -> void:
	if not active:
		return
	
	OS.shell_open(uri)
