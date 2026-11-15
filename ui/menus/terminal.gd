class_name Terminal extends ScrollContainer

signal switch_to_game
signal switch_to_minigame(minigame_name: String)

@onready var history_container: HistoryOutputContainer = %HistoryOutputContainer
@onready var input_row: InputRow = %InputRow

func _ready() -> void:
	on_history_container_start()
	
	history_container.start.connect(on_history_container_start)
	history_container.done.connect(on_history_container_done)
	
	input_row.command_submitted.connect(on_command_submitted)

func on_command_submitted(prompt: String, new_text: String) -> void:
	history_container.add_history_line(prompt + new_text)
	
	process_command(new_text)

func process_command(cmd: String) -> void:
	var parts = cmd.split(" ", false)
	if parts.size() == 0:
		return

	if parts[0] in GlobalVariables.minigames:
		switch_to_minigame.emit(parts[0])
		history_container.add_history_line("'%s' got started." % parts[0])
		return
	
	match parts[0].to_lower():
		"help":
			history_container.add_history_line("Available commands: help, clear, welcome, hack")
		"clear":
			history_container.clear()
		"welcome":
			history_container.add_welcome_text()
		"hack":
			switch_to_game.emit()
		_:
			history_container.add_history_line("'%s' is not recognized as a command." % parts[0])

func on_history_container_start() -> void:
	input_row.unfocus()

func on_history_container_done() -> void:
	input_row.focus()
	await get_tree().process_frame
	await get_tree().process_frame
	ensure_control_visible(input_row)

func activate() -> void:
	process_mode = Node.PROCESS_MODE_INHERIT
	visible = true

func deactivate() -> void:
	process_mode = Node.PROCESS_MODE_DISABLED
	visible = false
