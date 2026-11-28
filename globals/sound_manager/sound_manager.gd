extends Node

# Multi SFX
@onready var keystroke_audio_stream_player: AudioStreamPlayer = %KeystrokeAudioStreamPlayer
@onready var beep_player: AudioStreamPlayer = %BeepPlayer
@onready var whoosh_player: AudioStreamPlayer = %WhooshPlayer
# Single SFX
@onready var mouse_click_player: AudioStreamPlayer = %MouseClickPlayer
@onready var pop_up_player: AudioStreamPlayer = %PopUpPlayer
@onready var error_player: AudioStreamPlayer = %ErrorPlayer
@onready var info_player: AudioStreamPlayer = %InfoPlayer
@onready var correct_player: AudioStreamPlayer = %CorrectPlayer
@onready var clickable_label_hover_player: AudioStreamPlayer = %ClickableLabelHoverPlayer
@onready var glitch_player: AudioStreamPlayer = %GlitchPlayer
@onready var success_player: AudioStreamPlayer = %SuccessPlayer
@onready var fail_player: AudioStreamPlayer = %FailPlayer
# Ambient
@onready var loading_player: AudioStreamPlayer = %LoadingPlayer
@onready var computer_hum_player: AudioStreamPlayer = %ComputerHumPlayer
@onready var startup_player: AudioStreamPlayer = %StartupPlayer
@onready var turn_on_player: AudioStreamPlayer = %TurnOnPlayer


var active: bool = true
var keystrok_audio_active: bool = true

func _input(event: InputEvent) -> void:
	if event is InputEventKey:
		play_keystroke_audio()
		pass
	if event.is_action_pressed("left_mouse"):
		play_mouse_click(0.15)

func change_volume(new_volume: float) -> void:
	AudioServer.set_bus_volume_linear(AudioServer.get_bus_index("SoundEffects"), remap(new_volume, 0.0, 1.0, -20.0, 20.0))

func play_keystroke_audio() -> void:
	if not keystrok_audio_active:
		return
	play_sound(keystroke_audio_stream_player)

func play_beep() -> void:
	play_sound(beep_player)

func play_whoosh() -> void:
	play_sound(whoosh_player)


func play_mouse_click(time: float = 0.0) -> void:
	play_sound(mouse_click_player, time)

func play_pop_up() -> void:
	play_sound(pop_up_player)

func play_error() -> void:
	play_sound(error_player)

func play_info(time: float = 0.0) -> void:
	play_sound(info_player, time)

func play_correct() -> void:
	play_sound(correct_player)

func play_clickable_label_hover_player() -> void:
	play_sound(clickable_label_hover_player)

func play_glitch() -> void:
	play_sound(glitch_player)

func stop_glitch() -> void:
	stop_sound(glitch_player)

func play_success() -> void:
	play_sound(success_player)

func play_fail() -> void:
	play_sound(fail_player)


func play_loading() -> void:
	play_sound(loading_player)

func stop_loading() -> void:
	stop_sound(loading_player)

func play_computer_hum() -> void:
	play_sound(computer_hum_player)

func play_startup() -> void:
	play_sound(startup_player)

func play_turn_on(time: float = 0.0) -> void:
	play_sound(turn_on_player, time)

func play_sound(player: AudioStreamPlayer, time: float = 0.0) -> void:
	if active:
		player.play(time)

func stop_sound(player: AudioStreamPlayer) -> void:
	player.stop()
