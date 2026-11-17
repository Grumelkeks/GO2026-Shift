class_name PopUpWindow extends Control

enum STATUS{
	OPEN,
	CLOSED,
	OPENING,
	CLOSING,
}

signal status_changed(status: STATUS)

@onready var data_container: MarginContainer = %DataContainer

var tween: Tween

func _ready() -> void:
	scale = Vector2(0.0, 0.0)
	process_mode = Node.PROCESS_MODE_DISABLED

func open(_data: String = "", duration: float = 0.4) -> void:
	SoundManager.pop_up_player.play()
	status_changed.emit(STATUS.OPENING)
	_reset_tween()
	tween.tween_property(self, "scale", Vector2(1.0, 1.0), duration)
	tween.finished.connect(func(): status_changed.emit(STATUS.OPEN))

func close(duration: float = 0.2) -> void:
	status_changed.emit(STATUS.CLOSING)
	_reset_tween()
	tween.tween_property(self, "scale", Vector2(0.0, 0.0), duration)
	tween.finished.connect(closed)

func closed() -> void:
	status_changed.emit(STATUS.CLOSED)

func _reset_tween() -> void:
	if tween:
		tween.kill()
	
	tween = create_tween().set_ease(Tween.EASE_IN_OUT).set_trans(Tween.TRANS_CIRC)
