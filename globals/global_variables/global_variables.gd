extends Node

@export var minigames : Array[String] = [
	"Buttons",
	"ButtonsEscape",
	"ButtonShift",
	"SlidePuzzle",
]

@export var minigames_dict : Dictionary[String, PackedScene] = {
	"Buttons" : preload("uid://c0n3o0ekkik5p"),
	"ButtonsEscape" : preload("uid://d2ang6gmhhhts"),
	"ButtonShift" : preload("uid://cgmc00q75mox7"),
	"SlidePuzzle" : preload("uid://0cl5yg7vylpf"),
}
