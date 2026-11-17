extends Node

@export var minigames_dict : Dictionary[String, String] = {
	"Buttons" : "uid://c0n3o0ekkik5p",
	"ButtonsEscape" : "uid://d2ang6gmhhhts",
	"ButtonShift" : "uid://cgmc00q75mox7",
	"SlidePuzzle" : "uid://0cl5yg7vylpf",
	"Maze": "uid://cl2361e62ld3f",
}

var minigames : Array[String] = []
var minigames_unlocked_list : Dictionary[String, bool] = {}

var hacking_rows_highscore : int = 0
var minigames_played : int = 0
var hacking_rows_completed : int = 0

func _ready() -> void:
	minigames = minigames_dict.keys()
	for minigame_name in minigames:
		minigames_unlocked_list.set(minigame_name, false)

func unlock_minigame(minigame_name : String) -> void:
	minigames_unlocked_list.set(minigame_name, true)

func reset_stats() -> void:
	if hacking_rows_completed > hacking_rows_highscore:
		hacking_rows_highscore = hacking_rows_completed
	
	minigames_played = 0
	hacking_rows_completed = 0

func pick_next_minigame() -> String:
	var next_minigame = minigames.pick_random()
	unlock_minigame(next_minigame)
	return next_minigame
