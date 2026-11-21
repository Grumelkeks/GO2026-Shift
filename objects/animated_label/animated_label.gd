class_name AnimatedLabel extends Label

enum DIRS {
	Right,
	Left
}

signal animation_finished

@export var CHARS_PER_SECOND : float = 60.0

var tween : Tween

func set_visibility(_value: float) -> void:
	if tween:
		tween.kill()
	visible_ratio = 0.0

func animate(from: float = 0.0, to: float = 1.0, duration: float = (len(text)/CHARS_PER_SECOND)) -> void:
	_reset_tween()
	visible_ratio = from
	tween.tween_property(self, "visible_ratio", to, duration)

func delete_char_animated(dir: DIRS, duration: float = (len(text)/CHARS_PER_SECOND)) -> void:
	_reset_tween()
	visible_ratio = 1.0
	tween.tween_method(delete_char.bind(dir), 4, 0, duration)

func delete_char(value: int, dir: DIRS):
	if value < text.length():
		match dir:
			DIRS.Left:
				text = text.erase(0)
			DIRS.Right:
				text = text.erase(text.length() - 1)

func _reset_tween() -> void:
	if tween:
		tween.kill()
	
	tween = create_tween().set_ease(Tween.EASE_IN_OUT).set_trans(Tween.TRANS_QUAD)
	tween.finished.connect(_on_tween_finished)

func _on_tween_finished() -> void:
	animation_finished.emit()
