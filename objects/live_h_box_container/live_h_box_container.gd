class_name LiveVBoxContainer extends VBoxContainer

signal healthy_lives_changed(count: int)

@export var lives: int = 3

const LIVE = preload("uid://dpkfoh2ri3iv5")

var healthy_lives: Array[Live]

var tween: Tween
var active: bool = false

func activate(duration: float = 0.8) -> void:
	active = true
	if duration <= 0.0:
		modulate = Color(1.0, 1.0, 1.0, 1.0)
		return
	
	_reset_tween()
	tween.tween_property(self, "modulate", Color(1.0, 1.0, 1.0, 1.0), duration)

func deactivate(duration: float = 0.0) -> void:
	active = false
	if duration <= 0.0:
		modulate = Color(1.0, 1.0, 1.0, 0.0)
		return
	
	_reset_tween()
	tween.tween_property(self, "modulate", Color(1.0, 1.0, 1.0, 0.0), duration)

func _reset_tween() -> void:
	if tween:
		tween.kill()
	tween = create_tween().set_ease(Tween.EASE_IN_OUT).set_trans(Tween.TRANS_CIRC)

func _clear_lives() -> void:
	for live in get_children():
		live.queue_free()

func init() -> void:
	_clear_lives()
	for i in lives:
		var live = LIVE.instantiate()
		healthy_lives.append(live)
		add_child(live)

func damage_live() -> void:
	if not active:
		return
	if not healthy_lives.is_empty():
		healthy_lives.pop_back().damage()
	if healthy_lives.is_empty():
		healthy_lives_changed.emit(healthy_lives.size())
