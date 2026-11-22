class_name StickyKeyManager extends Node

signal progress_changed(progress: float)
signal activate

@export var max_time : float = 2.5
@export var min_count : int = 5


var time: float = max_time / min_count
var count : int = 0 : set = set_count
var count_timer : Timer

func _ready() -> void:
	init_count_timer()

func init_count_timer() -> void:
	count_timer = Timer.new()
	count_timer.one_shot = true
	add_child(count_timer)
	count_timer.timeout.connect(on_count_timer_timeout)

func reset_timer() -> void:
	count_timer.stop()
	count_timer.start(time)

func set_count(new_count: int) -> void:
	count = new_count
	progress_changed.emit(count/float(min_count))
	if count >= min_count and Input.is_action_just_pressed("shift"):
		count_timer.stop()
		count = 0
		activate.emit()

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("shift") or event.is_action_pressed("y"):
		count += 1
		reset_timer()

func on_count_timer_timeout() -> void:
	count = 0
