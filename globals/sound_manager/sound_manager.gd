extends Node

@onready var keystroke_audio_stream_player: AudioStreamPlayer = %KeystrokeAudioStreamPlayer

func _input(event: InputEvent) -> void:
	if event is InputEventKey:
		#keystroke_audio_stream_player.play()
		pass
