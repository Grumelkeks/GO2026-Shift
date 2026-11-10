class_name MinigamePopUp extends Control

signal done(won: bool)

@onready var minigame_container: MarginContainer = %MinigameContainer

var minigame: Minigame:
	set(new_minigame):
		minigame = new_minigame
		if minigame:
			minigame.won.connect(func(): done.emit(true))
			minigame.lost.connect(func(): done.emit(false))

var minigames: Array[PackedScene] = [
	#preload("uid://c0n3o0ekkik5p"),
	#preload("uid://bg75hftwes842"),
	preload("uid://cl2361e62ld3f")
]

func _ready() -> void:
	minigame = minigames.pick_random().instantiate()
	minigame_container.add_child(minigame)

func delete() -> void:
	queue_free()
