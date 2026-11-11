extends Minigame

@onready var shift_fake_button: ShiftFakeButton = %ShiftFakeButton
@onready var fake_slider: FakeSlider = %FakeSlider

func _ready() -> void:
	fake_slider.value_changed.connect(func(value: float): shift_fake_button.phase = value)
