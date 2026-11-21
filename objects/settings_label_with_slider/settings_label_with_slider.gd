@tool
class_name SettingsLavelWithSlider extends HBoxContainer

signal value_changed(new_value: float)

@export var label_text: String = "What this for?":
	set(new_text):
		label_text = new_text
		if label:
			label.text = label_text

@onready var label: Label = %Label
@onready var fake_slider: FakeSlider = %FakeSlider

func _ready() -> void:
	fake_slider.value_changed.connect(on_fake_slider_value_changed)
	if label:
		label.text = label_text

func on_fake_slider_value_changed(new_value: float) -> void:
	value_changed.emit(new_value)
