class_name MinigamePopUp extends PopUpWindow

signal done(won: bool)

var minigame: Minigame:
	set(new_minigame):
		minigame = new_minigame
		if minigame:
			minigame.won.connect(func(): _emit_done(true))
			minigame.lost.connect(func(): _emit_done(false))

func _emit_done(won : bool) -> void:
	done.emit(won)
	GlobalVariables.minigames_played += 1
	GlobalVariables.increase_minigame_play_time(minigame.minigame_name)

func _reset_random() -> void:
	_reset(GlobalVariables.pick_next_minigame())

func _reset(minigame_name: String) -> void:
	var minigame_packed : PackedScene = load(GlobalVariables.minigames_dict.get(minigame_name))
	if minigame_packed == null:
		return
	minigame = minigame_packed.instantiate()
	for child in data_container.get_children():
		child.queue_free()
	status_changed.connect(minigame.on_status_changed)
	minigame.blocked = true
	data_container.add_child(minigame)

func open(minigame_name: String = "", duration: float = 0.4) -> void:
	super(minigame_name, duration)
	if not minigame_name == "":
		_reset(minigame_name)
	else:
		_reset_random()

func activate() -> void:
	process_mode = Node.PROCESS_MODE_INHERIT
	visible = true

func deactivate() -> void:
	process_mode = Node.PROCESS_MODE_DISABLED
	visible = false
