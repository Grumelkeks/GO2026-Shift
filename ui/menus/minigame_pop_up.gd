class_name MinigamePopUp extends Control

enum STATUS{
	OPEN,
	CLOSED,
	OPENING,
	CLOSING,
}

signal done(won: bool)
signal status_changed(status: STATUS)

@onready var minigame_container: MarginContainer = %MinigameContainer

var minigame: Minigame:
	set(new_minigame):
		minigame = new_minigame
		if minigame:
			minigame.won.connect(func(): _emit_done(true))
			minigame.lost.connect(func(): _emit_done(false))

var tween: Tween

func _ready() -> void:
	scale = Vector2(0.0, 0.0)
	process_mode = Node.PROCESS_MODE_DISABLED

func _emit_done(won : bool) -> void:
	done.emit(won)
	GlobalVariables.minigames_played += 1

func _reset_random() -> void:
	_reset(GlobalVariables.minigames.pick_random())

func _reset(minigame_name: String) -> void:
	var minigame_packed : PackedScene = load(GlobalVariables.minigames_dict.get(minigame_name))
	if minigame_packed == null:
		return
	minigame = minigame_packed.instantiate()
	for child in minigame_container.get_children():
		child.queue_free()
	status_changed.connect(minigame.on_status_changed)
	minigame.blocked = true
	minigame_container.add_child(minigame)

func open(minigame_name: String = "", duration: float = 0.4) -> void:
	status_changed.emit(STATUS.OPENING)
	if not minigame_name == "":
		_reset(minigame_name)
	else:
		_reset_random()
	_reset_tween()
	tween.tween_property(self, "scale", Vector2(1.0, 1.0), duration)
	tween.finished.connect(func(): status_changed.emit(STATUS.OPEN))

func close(duration: float = 0.2) -> void:
	status_changed.emit(STATUS.CLOSING)
	_reset_tween()
	tween.tween_property(self, "scale", Vector2(0.0, 0.0), duration)
	tween.finished.connect(func(): status_changed.emit(STATUS.CLOSED))

func _reset_tween() -> void:
	if tween:
		tween.kill()
	
	tween = create_tween().set_ease(Tween.EASE_IN_OUT).set_trans(Tween.TRANS_CIRC)
