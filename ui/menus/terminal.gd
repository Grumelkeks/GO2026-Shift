extends Control

@onready var scroll_container: ScrollContainer = %ScrollContainer
@onready var history_container: HistoryOutputContainer = %HistoryOutputContainer
@onready var input_row: InputRow = %InputRow

@onready var sticky_key_manager: StickyKeyManager = %StickyKeyManager

@onready var fake_cursor_spawn_marker: FakeCursorSpawnMarker = %FakeCursorSpawnMarker

const MINIGAME_POP_UP = preload("uid://bcak5mp18dghp")

@onready var scroll_container_2: ScrollContainer = $MarginContainer/ScrollContainer2
@onready var game_loop_container: GameLoopContainer = $MarginContainer/ScrollContainer2/GameLoopContainer

func _process(delta: float) -> void:
	scroll_container_2.ensure_control_visible(game_loop_container.hacking_array.back())

func _ready() -> void:
	on_history_container_start()
	
	history_container.start.connect(on_history_container_start)
	history_container.done.connect(on_history_container_done)
	
	input_row.command_submitted.connect(on_command_submitted)
	sticky_key_manager.activate.connect(on_sticky_key_manager_active)

func on_command_submitted(prompt: String, new_text: String) -> void:
	history_container.add_history_line(prompt + new_text)
	
	process_command(new_text)

func process_command(cmd: String) -> void:
	var parts = cmd.split(" ", false)
	if parts.size() == 0:
		return
	
	match parts[0].to_lower():
		"help":
			history_container.add_history_line("Available commands: help, clear, welcome")
		"clear":
			history_container.clear()
		"welcome":
			history_container.add_welcome_text()
		_:
			history_container.add_history_line("'%s' is not recognized as a command." % parts[0])

func on_history_container_start() -> void:
	input_row.unfocus()

func on_history_container_done() -> void:
	input_row.focus()
	await get_tree().process_frame
	await get_tree().process_frame
	scroll_container.ensure_control_visible(input_row)

func on_sticky_key_manager_active() -> void:
	var minigame_pop_up : MinigamePopUp = MINIGAME_POP_UP.instantiate()
	add_child(minigame_pop_up)
	#get_tree().paused = true
