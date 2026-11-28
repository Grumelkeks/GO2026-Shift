extends AppPopUpWindow

@export var pause_texture: Texture2D
@export var play_texture: Texture2D

@onready var credits: Credits = $MarginContainer/NinePatchRect/DataContainer/SubViewportContainer/SubViewport/Credits
@onready var play_button: FakeButton = $MarginContainer/NinePatchRect/PlayButton

var playing : bool = true:
	set(new_value):
		playing = new_value
		if playing:
			play_button.button_sprite_2d.texture = pause_texture
		else:
			play_button.button_sprite_2d.texture = play_texture

@onready var fake_slider: FakeSlider = %FakeSlider

func _ready() -> void:
	super()
	fake_slider.value_changed.connect(on_fake_slider_value_changed)

func open(data: String = "", duration: float = 0.4) -> void:
	super(data, duration)
	_play_credits()

func close(duration: float = 0.2) -> void:
	super(duration)
	_stop_playing()
	credits.stop()

func _on_fake_button_2_pressed() -> void:
	if playing:
		_stop_playing()
	else:
		_play_credits()

func _play_credits():
	playing = true
	credits.roll_credits()

func _stop_playing():
	playing = false
	credits.pause()

func on_fake_slider_value_changed(new_value: float) -> void:
	if fake_slider.currently_pressed:
		var credits_rolling: bool = credits.animation_playing()
		credits.roll_credits()
		credits.animation_player.seek(new_value * 20.0)
		if not credits_rolling:
			credits.pause()

func _process(_delta: float) -> void:
	if credits.animation_playing():
		fake_slider.value = credits.get_animation_time()
