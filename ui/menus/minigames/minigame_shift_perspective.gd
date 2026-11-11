extends Minigame

@onready var shift_fake_button: ShiftFakeButton = %ShiftFakeButton

@onready var fake_slider: FakeSlider = %FakeSlider
@onready var fake_slider_2: FakeSlider = %FakeSlider2

func _ready() -> void:
	fake_slider.value_changed.connect(func(value: float): shift_fake_button.phase_x = value)
	fake_slider_2.value_changed.connect(func(value: float): shift_fake_button.phase_y = value)
