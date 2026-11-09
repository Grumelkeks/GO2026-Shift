class_name Minigame extends Control

signal won
signal lost

@export var unblock_time : float = 0.5
@export var fake_cursor_spawn : FakeCursorSpawnMarker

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
