extends Minigame

@onready var shift_fake_button: ShiftFakeButton = %ShiftFakeButton

@onready var fake_slider_x: FakeSlider = %FakeSliderX
@onready var fake_slider_y: FakeSlider = %FakeSliderY

@export var sensitivity := 0.7

@export var max_scramble := 0.5

func scramble_input(value: float, rand_zero: float, rand_one: float) -> float:
	var zero_val : float = 0.0
	var one_val : float = 0.96
	var scrambled_value : float = 0.0
	
	if value <= rand_zero:
		scrambled_value = remap(value, 0.0, rand_zero, 0.5, zero_val)
	elif value > rand_zero and value <= rand_one:
		scrambled_value = remap(value, rand_zero, rand_one, zero_val, one_val)
	elif value > rand_one:
		scrambled_value = remap(value, rand_one, 1.0, one_val, 0.5)
	
	return scrambled_value

func _ready() -> void:
	super()
	var rand_x_zero : float = randf_range(0.2, 0.5)
	var rand_x_one : float = randf_range(rand_x_zero + 0.2, 0.8)
	var rand_y_zero : float = randf_range(0.2, 0.5)
	var rand_y_one : float = randf_range(rand_y_zero + 0.2, 0.8)
	
	var rand_x_init : float = randf_range(rand_x_zero + 0.08, rand_x_one - 0.08)
	var rand_y_init : float = randf_range(rand_y_zero + 0.08, rand_y_one - 0.08)
	
	fake_slider_x.value_changed.connect(func(value: float): shift_fake_button.phase_x = scramble_input(value,rand_x_zero, rand_x_one))
	fake_slider_y.value_changed.connect(func(value: float): shift_fake_button.phase_y = scramble_input(value,rand_y_zero, rand_y_one))
	
	fake_slider_x.value = rand_x_init
	fake_slider_y.value = rand_y_init
	
	shift_fake_button.front_pressed.connect(func(): lost.emit())
	shift_fake_button.back_pressed.connect(func(): won.emit())
