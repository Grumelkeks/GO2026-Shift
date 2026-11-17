class_name Minigame extends Control

signal won
signal lost

@export var unblock_time : float = 0.5
@onready var fake_cursor_spawn_marker: FakeCursorSpawnMarker = %FakeCursorSpawnMarker

@onready var capslock_label: Label = %CapslockLabel

var blocked : bool = false:
	set(new_value):
		blocked = new_value
		if not blocked:
			process_mode = Node.PROCESS_MODE_INHERIT
		else:
			process_mode = Node.PROCESS_MODE_DISABLED

func _ready() -> void:
	_set_difficulty(GlobalVariables.minigames_played)

func _won() -> void:
	#TODO: REMOVE
	SoundManager.correct_player.play()
	print("WON")
	won.emit()

func _lost() -> void:
	#TODO: REMOVE
	SoundManager.error_player.play()
	print("LOST")
	lost.emit()

func _set_difficulty(number : int) -> void:
	printerr("Difficulty Setter not implemented in %s" % [name])
	

func on_status_changed(status: MinigamePopUp.STATUS) -> void:
	match status:
		MinigamePopUp.STATUS.OPEN:
			fake_cursor_spawn_marker.update()
			blocked = false
