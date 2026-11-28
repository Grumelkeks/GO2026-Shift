extends Node

@export var minigames_dict : Dictionary[String, String] = {
	"Buttons" : "uid://c0n3o0ekkik5p",
	"ButtonsEscape" : "uid://d2ang6gmhhhts",
	"ButtonShift" : "uid://cgmc00q75mox7",
	
	"SlidePuzzle" : "uid://0cl5yg7vylpf",
	"Maze": "uid://cl2361e62ld3f",
	"ShiftingCups": "uid://cmq0rf60f1cmy",
	
	"CaesarShift": "uid://sfng3j00ckxh",
	"Tower": "uid://c0ngqffxvccgr",
	"SlidingFloor": "uid://unq8hsjw4dsq",
	
	"JigsawPuzzle": "uid://un6cm6po6v2u",
	#"GearShift": "uid://c4ybk5xt7njqb",
	
}

var minigames : Array[String] = []
var minigames_ordered : Array[String] = []
var minigames_unlocked_list : Dictionary[String, bool] = {}
var last_minigame : String = "ButtonsEscape"

var hacking_rows_highscore : int = 0
var minigames_played : int = 0
var minigame_play_times: Dictionary[String, int]
var hacking_rows_completed : int = 0

var game_won: bool = false
var admin_game_won: bool = false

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
	match minigames_played:
		0:
			unlock_minigame("Buttons")
			return "Buttons"
		1:
			unlock_minigame("ButtonsEscape")
			return "ButtonsEscape"
		_:
			return _semi_random_minigame()

func _fully_random_minigame() -> String:
	var next_minigame = minigames.pick_random()
	unlock_minigame(next_minigame)
	return next_minigame

func _semi_random_minigame() -> String:
	if minigames_ordered.size() < 3:
		minigames_ordered = minigames.duplicate()
		minigames_ordered.erase("Buttons") #Buttons would be boring later
		minigames_ordered.shuffle()
	var next_minigame = minigames_ordered.pop_back()
	if next_minigame == last_minigame:
		next_minigame = minigames_ordered.pop_back()
	unlock_minigame(next_minigame)
	last_minigame = next_minigame # for future reference
	return next_minigame

func increase_minigame_play_time(minigame_name: String) -> void:
	minigame_play_times.set(minigame_name, minigame_play_times.get_or_add(minigame_name, 0) + 1)

func get_minigame_play_times(minigame_name: String) -> int:
	return minigame_play_times.get_or_add(minigame_name, 0)
