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
@onready var startup_player: AudioStreamPlayer = $SingleSFX/StartupPlayer
# Ambient
@onready var loading_player: AudioStreamPlayer = %LoadingPlayer
@onready var computer_hum_player: AudioStreamPlayer = %ComputerHumPlayer



func _input(event: InputEvent) -> void:
	if event is InputEventKey:
		keystroke_audio_stream_player.play()
		pass
	if event.is_action_pressed("left_mouse"):
		mouse_click_player.play(0.15)
