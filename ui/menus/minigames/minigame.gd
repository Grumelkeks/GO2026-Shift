class_name Minigame extends Control

@warning_ignore("unused_signal")
signal won
@warning_ignore("unused_signal")
signal lost

@export var unblock_time : float = 0.5
@onready var fake_cursor_spawn_marker: FakeCursorSpawnMarker = %FakeCursorSpawnMarker

@onready var capslock_label: Label = %CapslockLabel

var blocked : bool = true
var timer : Timer

func _ready() -> void:
	init_timer()

func init_timer() -> void:
	timer = Timer.new()
	timer.one_shot = true
	timer.timeout.connect(func(): blocked = false)
	add_child(timer)
	timer.start(unblock_time)
