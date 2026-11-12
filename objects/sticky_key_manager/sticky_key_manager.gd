class_name StickyKeyManager extends Node

signal progress_changed(progress: float)
signal activate

@export var max_time : float = 2.0
@export var min_count : int = 5

var count : int = 0 : set = set_count
var count_timer : Timer

func _ready() -> void:
	init_count_timer()

func init_count_timer() -> void:
	count_timer = Timer.new()
	count_timer.one_shot = true
	add_child(count_timer)
	count_timer.timeout.connect(on_count_timer_timeout)

func set_count(new_count: int) -> void:
	count = new_count
	progress_changed.emit(count/float(min_count))
	if count == 1:
		count_timer.start(max_time)
	if count >= min_count:
		count_timer.stop()
		count = 0
		activate.emit()


func _input(event: InputEvent) -> void:
	if event.is_action_pressed("shift"):
		count += 1

func on_count_timer_timeout() -> void:
	count = 0
