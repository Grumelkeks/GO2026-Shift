extends Node

@export var minigames_dict : Dictionary[String, String] = {
	"Buttons" : "uid://c0n3o0ekkik5p",
	"ButtonsEscape" : "uid://d2ang6gmhhhts",
	"ButtonShift" : "uid://cgmc00q75mox7",
	"SlidePuzzle" : "uid://0cl5yg7vylpf",
	"Maze": "uid://cl2361e62ld3f",
}

var minigames : Array[String] = []

var hacking_rows_highscore : int = 0
var minigames_played : int = 0
var hacking_rows_completed : int = 0

func _ready() -> void:
	minigames = minigames_dict.keys()

func reset_stats() -> void:
	if hacking_rows_completed > hacking_rows_highscore:
		hacking_rows_highscore = hacking_rows_completed
	
	minigames_played = 0
	hacking_rows_completed = 0
