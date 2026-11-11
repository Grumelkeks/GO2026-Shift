class_name MinigamePopUp extends Control

signal done(won: bool)
signal activity_changed(active: bool)


@onready var minigame_container: MarginContainer = %MinigameContainer

var minigame: Minigame:
	set(new_minigame):
		minigame = new_minigame
		if minigame:
			minigame.won.connect(func(): done.emit(true))
			minigame.lost.connect(func(): done.emit(false))

var tween: Tween

func _ready() -> void:
	scale = Vector2(0.0, 0.0)
	process_mode = Node.PROCESS_MODE_DISABLED

func _reset_random() -> void:
	_reset(GlobalVariables.minigames.pick_random())

func _reset(minigame_name: String) -> void:
	var minigame_packed : PackedScene = GlobalVariables.minigames_dict.get(minigame_name)
	if minigame_packed == null:
		return
	minigame = minigame_packed.instantiate()
	for child in minigame_container.get_children():
		child.queue_free()
	minigame_container.add_child(minigame)

func activate(minigame_name: String = "", duration: float = 0.4) -> void:
	activity_changed.emit(true)
	if not minigame_name == "":
		_reset(minigame_name)
	else:
		_reset_random()
	_reset_tween()
	tween.tween_property(self, "scale", Vector2(1.0, 1.0), duration)

func deactivate(duration: float = 0.2) -> void:
	_reset_tween()
	tween.tween_property(self, "scale", Vector2(0.0, 0.0), duration)
	tween.finished.connect(func(): activity_changed.emit(false))

func _reset_tween() -> void:
	if tween:
		tween.kill()
	
	tween = create_tween().set_ease(Tween.EASE_IN_OUT).set_trans(Tween.TRANS_CIRC)
