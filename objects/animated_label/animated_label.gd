class_name AnimatedLabel extends Label

signal animation_finished

@export var CHARS_PER_SECOND : float = 60.0

var tween : Tween

func _ready() -> void:
	visible_ratio = 0

func set_visibility(value: float) -> void:
	if tween:
		tween.kill()
	visible_ratio = value

func animate(from: float = 0.0, to:float = 1.0, duration: float = (len(text)/CHARS_PER_SECOND)) -> void:
	_reset_tween()
	visible_ratio = from
	tween.tween_property(self, "visible_ratio", to, duration)

func _reset_tween() -> void:
	if tween:
		tween.kill()
	
	tween = create_tween().set_ease(Tween.EASE_IN_OUT).set_trans(Tween.TRANS_QUAD)
	tween.finished.connect(_on_tween_finished)

func _on_tween_finished() -> void:
	animation_finished.emit()
