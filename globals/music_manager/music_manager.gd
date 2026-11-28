extends Node

enum CLIPS {
	Desktop,
	Game,
	Minigame,
	GameEnd,
	Silence,
}

@onready var music_stream_player: AudioStreamPlayer = %MusicStreamPlayer

var clips_dict: Dictionary[CLIPS, String] = {
	CLIPS.Desktop: "Desktop",
	CLIPS.Game: "Game",
	CLIPS.Minigame: "Minigame",
	CLIPS.Silence: "Silence",
	CLIPS.GameEnd: "GameEnd"
}

func _ready() -> void:
	start_music()

func switch_music(to: CLIPS) -> void:
	if music_stream_player["parameters/switch_to_clip"] != clips_dict[to]:
		music_stream_player["parameters/switch_to_clip"] = clips_dict[to]

func stop_music() -> void:
	music_stream_player.stop()

func start_music() -> void:
	music_stream_player.play()

func change_volume(new_volume: float) -> void:
	AudioServer.set_bus_volume_linear(AudioServer.get_bus_index("Music"), remap(new_volume, 0.0, 1.0, -20.0, 20.0))
