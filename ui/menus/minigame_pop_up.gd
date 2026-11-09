class_name MinigamePopUp extends Control

@onready var minigame_container: MarginContainer = %MinigameContainer

var minigame: Minigame:
	set(new_minigame):
		minigame = new_minigame
		if minigame:
			minigame.won.connect(on_won)
			minigame.lost.connect(on_lost)

var minigames: Array[PackedScene] = [
	#preload("uid://c0n3o0ekkik5p"),
	#preload("uid://bg75hftwes842"),
	preload("uid://cl2361e62ld3f")
]

func _ready() -> void:
	minigame = minigames.pick_random().instantiate()
	minigame_container.add_child(minigame)

func on_won() -> void:
	get_tree().paused = false
	queue_free()

func on_lost() -> void:
	get_tree().paused = false
	queue_free()
