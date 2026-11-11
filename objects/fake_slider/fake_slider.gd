@tool
class_name FakeSlider extends Node2D

signal value_changed(value: float)

@export var up_down: bool = false
@export_range(32, 512, 16) var length: int = 128:
	set(new_length):
		length = new_length
		@warning_ignore("integer_division")
		lower_bound = -length/2 + 8
		@warning_ignore("integer_division")
		upper_bound = length/2 - 8
		if Engine.is_editor_hint():
			nine_patch_rect.custom_minimum_size.x = length
			nine_patch_rect.custom_maximum_size.x = length

@onready var nine_patch_rect: NinePatchRect = %NinePatchRect
@onready var fake_button: FakeButton = %FakeButton

@warning_ignore("integer_division")
var lower_bound: float = -length/2 + 8
@warning_ignore("integer_division")
var upper_bound: float = length/2 - 8

var value: float = 0.5:
	set(new_value):
		value = new_value
		value_changed.emit(value)

var currently_pressed : bool = false

func _ready() -> void:
	rotation_degrees = 90 if up_down else 0
	nine_patch_rect.custom_minimum_size.x = length
	nine_patch_rect.custom_maximum_size.x = length
	
	fake_button.pressed.connect(on_fake_button_pressed)
	fake_button.released.connect(on_fake_button_released)

func on_fake_button_pressed() -> void:
	currently_pressed = true

func on_fake_button_released() -> void:
	currently_pressed = false

func _process(_delta: float) -> void:
	if currently_pressed:
		if up_down:
			fake_button.global_position.y = MouseManager.fake_cursor.global_position.y
			fake_button.position.y = clamp(fake_button.position.y, lower_bound, upper_bound)
		else:
			fake_button.global_position.x = MouseManager.fake_cursor.global_position.x
			fake_button.position.x = clamp(fake_button.position.x, lower_bound, upper_bound)
		value = remap(fake_button.position.x, lower_bound, upper_bound, 0.0, 1.0)
