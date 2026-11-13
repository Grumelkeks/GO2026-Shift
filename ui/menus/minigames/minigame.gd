class_name Minigame extends Control

@warning_ignore("unused_signal")
signal won
@warning_ignore("unused_signal")
signal lost

@export var unblock_time : float = 0.5
@onready var fake_cursor_spawn_marker: FakeCursorSpawnMarker = %FakeCursorSpawnMarker

@onready var capslock_label: Label = %CapslockLabel

var blocked : bool = true:
	set(new_value):
		blocked = new_value
		if not blocked:
			process_mode = Node.PROCESS_MODE_INHERIT
		else:
			process_mode = Node.PROCESS_MODE_DISABLED

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_DISABLED

func on_status_changed(status: MinigamePopUp.STATUS) -> void:
	match status:
		MinigamePopUp.STATUS.OPEN:
			fake_cursor_spawn_marker.update()
			blocked = false
