extends Node

@export var minigames : Array[String] = [
	"Buttons",
	"ButtonsEscape",
	"ButtonShift",
]

@export var minigames_dict : Dictionary[String, PackedScene] = {
	"Buttons" : preload("uid://c0n3o0ekkik5p"),
	"ButtonsEscape" : preload("uid://d2ang6gmhhhts"),
	"ButtonShift" : preload("uid://cgmc00q75mox7"),
}
