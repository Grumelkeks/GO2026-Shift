extends PopUpWindow
class_name TutorialPopUpAdmin

@onready var ok_button: FakeButton = %OKButton

signal tutorial_finished

func _ready() -> void:
	scale = Vector2(0.0, 0.0)
	ok_button.pressed.connect(func(): end_tutorial())

func end_tutorial():
	close()
	tutorial_finished.emit()
