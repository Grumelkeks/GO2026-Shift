@tool
class_name SlidePuzzleFakeButton extends FakeButton

const size: float = 64.0
@onready var number_label: Label = %NumberLabel

func set_number_label_text(text: String) -> void:
	number_label.text = text
