extends Node

@export var minigames : Array[String] = [
	"Buttons",
	"Maze"
]

@export var minigames_dict : Dictionary[String, PackedScene] = {
	"Buttons" : preload("uid://c0n3o0ekkik5p"),
	"Maze" : preload("uid://cl2361e62ld3f"),
	
}
