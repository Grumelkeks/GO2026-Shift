class_name HackingGame extends Control

signal sticky_key_activate()
signal sticky_key_progress_changed(progress: float)

@onready var margin_container: MarginContainer = $MarginContainer
@onready var game_loop_container: GameLoopContainer = %GameLoopContainer
@onready var scroll_container_game_loop: ScrollContainerGameLoop = %ScrollContainerGameLoop
@onready var tutorial_pop_up: PopUpWindow = $TutorialPopUp
@onready var terminal_bg: TerminalBG = $TerminalBG

@onready var sticky_key_manager: StickyKeyManager = %StickyKeyManager

var first_time = true

signal game_done(won : bool)

func _ready() -> void:
	connect_sticky_key_manager()

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("win"):
		game_loop_container._win()
	elif event.is_action_pressed("lose"):
		game_loop_container._fail()

func connect_sticky_key_manager() -> void:
		sticky_key_manager.activate.connect(on_sticky_key_manager_activate)
		sticky_key_manager.progress_changed.connect(on_sticky_key_manager_progress_changed)

func on_sticky_key_manager_activate() -> void:
	if game_loop_container.game_active:
		sticky_key_activate.emit()

func on_sticky_key_manager_progress_changed(progress: float) -> void:
	if game_loop_container.game_active:
		sticky_key_progress_changed.emit(progress)

func activate() -> void:
	process_mode = Node.PROCESS_MODE_INHERIT
	self.scale = Vector2(0.0, 0.0)
	visible = true
	game_loop_container.initialize()
	
	await _startup_animation()
	
	MusicManager.switch_music(MusicManager.CLIPS.Game)
	game_loop_container.start_game()

func _open(duration: float = 0.4) -> void:
	var tween = get_tree().create_tween()
	tween.tween_property(self, "scale", Vector2(1.0, 1.0), duration)

func _startup_animation():
	SoundManager.info_player.play(0.05)
	SoundManager.loading_player.play()
	_open(0.2)
	terminal_bg.toggle_visibility_endgame(false)
	terminal_bg.start_loading()
	await get_tree().create_timer(1.0).timeout
	terminal_bg.stop_loading()
	
	scroll_container_game_loop.process_mode = Node.PROCESS_MODE_INHERIT
	await game_loop_container.build_ui(0.1, 1, 1, 5)
	
	if first_time:
		tutorial_pop_up.open()
		await tutorial_pop_up.tutorial_finished
		first_time = false
	SoundManager.loading_player.stop()

func deactivate() -> void:
	process_mode = Node.PROCESS_MODE_DISABLED
	visible = false

func _on_game_loop_container_done(won: bool) -> void:
	match won:
		true:
			terminal_bg.show_win()
		false:
			terminal_bg.show_fail()
	
	# TODO: Replace with waiting for input or something
	await get_tree().create_timer(5.0).timeout
	game_done.emit(won)
