extends AppPopUpWindow

@export var pause_texture: Texture2D
@export var play_texture: Texture2D

@onready var credits: Control = $MarginContainer/NinePatchRect/DataContainer/SubViewportContainer/SubViewport/Credits
@onready var play_button: FakeButton = $MarginContainer/NinePatchRect/PlayButton

var playing : bool = true

func open(data: String = "", duration: float = 0.4) -> void:
	super(data, duration)
	_play_credits()

func close(duration: float = 0.2) -> void:
	super(duration)
	credits.stop()

func _on_fake_button_2_pressed() -> void:
	if playing:
		play_button.button_sprite_2d.texture = play_texture
		_stop_playing()
	else:
		play_button.button_sprite_2d.texture = pause_texture
		_play_credits()

func _play_credits():
	playing = true
	credits.roll_credits()

func _stop_playing():
	playing = false
	credits.pause()
