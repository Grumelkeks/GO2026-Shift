@tool
class_name SlidingPuzzleFakeButton extends FakeButton

@onready var number_label: Label = %NumberLabel

func set_number_label_text(text: String) -> void:
	number_label.text = text
