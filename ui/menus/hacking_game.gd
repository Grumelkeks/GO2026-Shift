class_name HackingGame extends Control

enum MODES{
	Normal,
	Admin,
}

signal sticky_key_activate()
signal sticky_key_progress_changed(progress: float)
signal game_done(won : bool)

const TIME_PER_ROW: float = 0.4

@onready var margin_container: MarginContainer = $MarginContainer
@onready var game_loop_container: GameLoopContainer = %GameLoopContainer
@onready var scroll_container_game_loop: ScrollContainerGameLoop = %ScrollContainerGameLoop
@onready var tutorial_pop_up: TutorialPopUp = %TutorialPopUp
@onready var tutorial_pop_up_admin: TutorialPopUpAdmin = %TutorialPopUpAdmin
@onready var terminal_bg: TerminalBG = $TerminalBG

@onready var timing_bar: TimingBar = %TimingBar
@onready var live_v_box_container: LiveVBoxContainer = %LiveVBoxContainer

@onready var sticky_key_manager: StickyKeyManager = %StickyKeyManager

var first_time = true
var first_time_admin = true

var mode_rows: Dictionary[MODES, int] = {
	MODES.Normal: 50,
	MODES.Admin: 200,
}

var row_pointer_times: Dictionary[MODES, float] = {
	MODES.Normal: 1.2,
	MODES.Admin: 2.0,
}

var current_mode: MODES = MODES.Normal:
	set(new_mode):
		current_mode = new_mode
		game_loop_container.row_pointer_time = row_pointer_times[current_mode]
		game_loop_container.row_count = mode_rows[current_mode]
		

var timer: Timer = Timer.new()
var tween: Tween

func _ready() -> void:
	add_child(timer)
	connect_sticky_key_manager()
	live_v_box_container.healthy_lives_changed.connect(on_healthy_lives_changed)
	
	game_loop_container.ran_into_branch.connect(on_ran_into_branch)

func _input(event: InputEvent) -> void:
	if Engine.is_embedded_in_editor():
		if event.is_action_pressed("win"):
			game_loop_container._win()
		elif event.is_action_pressed("lose"):
			game_loop_container._fail()

func on_ran_into_branch() -> void:
	live_v_box_container.damage_live()

func connect_sticky_key_manager() -> void:
		sticky_key_manager.activate.connect(on_sticky_key_manager_activate)
		sticky_key_manager.progress_changed.connect(on_sticky_key_manager_progress_changed)

func on_sticky_key_manager_activate() -> void:
	if game_loop_container.game_active:
		sticky_key_activate.emit()

func on_sticky_key_manager_progress_changed(progress: float) -> void:
	if game_loop_container.game_active:
		sticky_key_progress_changed.emit(progress)

func set_mode(mode: MODES = MODES.Normal) -> void:
	current_mode = mode

func activate() -> void:
	process_mode = Node.PROCESS_MODE_INHERIT
	self.scale = Vector2(0.0, 0.0)
	visible = true
	game_loop_container.initialize()
	
	await _startup_animation()
	
	MusicManager.switch_music(MusicManager.CLIPS.Game)
	game_loop_container.start_game()
	match current_mode:
		MODES.Normal:
			start_game_timer()
		MODES.Admin:
			start_game_timer()
			start_game_lives()

func _open(duration: float = 0.4) -> void:
	_reset_tween()
	tween.tween_property(self, "scale", Vector2(1.0, 1.0), duration)

func _startup_animation():
	timing_bar.deactivate(0.0)
	live_v_box_container.deactivate(0.0)
	SoundManager.play_info(0.05)
	SoundManager.play_loading()
	_open(0.4)
	terminal_bg.toggle_visibility_endgame(false)
	terminal_bg.start_loading()
	await get_tree().create_timer(1.0).timeout
	terminal_bg.stop_loading()
	
	scroll_container_game_loop.process_mode = Node.PROCESS_MODE_INHERIT
	await game_loop_container.build_ui(0.1, 1, 1, 5)
	
	match current_mode:
		MODES.Normal:
			if first_time:
				tutorial_pop_up.open()
				await tutorial_pop_up.tutorial_finished
				first_time = false
		MODES.Admin:
			if first_time_admin:
				tutorial_pop_up_admin.open()
				await tutorial_pop_up_admin.tutorial_finished
				first_time_admin = false
	SoundManager.stop_loading()

func deactivate() -> void:
	process_mode = Node.PROCESS_MODE_DISABLED
	visible = false

func start_game_timer() -> void:
	timing_bar.activate()
	var time = mode_rows[current_mode] * TIME_PER_ROW
	
	timing_bar.value = 100.0
	_reset_tween()
	tween.tween_property(timing_bar, "value", 0.0, time)
	await  tween.finished
	game_lost()

func start_game_lives() -> void:
	live_v_box_container.init()
	live_v_box_container.activate()

func on_healthy_lives_changed(healthy_lives: int) -> void:
	if healthy_lives <= 0:
		game_lost()

func _reset_tween() -> void:
	if tween:
		tween.kill()
	tween = create_tween()

func game_lost() -> void:
	_on_game_loop_container_done(false)

func minigame_failed() -> void:
	live_v_box_container.damage_live()
	game_loop_container.lock_game(1.0)

func _on_game_loop_container_done(won: bool) -> void:
	MusicManager.switch_music(MusicManager.CLIPS.GameEnd)
	tween.stop()
	game_loop_container.disable()
	live_v_box_container.deactivate(2.0)
	
	ShaderManager.activate_error()
	await get_tree().create_timer(0.3).timeout
	ShaderManager.deactivate_error()
	await get_tree().create_timer(0.1).timeout
	ShaderManager.activate_error()
	await get_tree().create_timer(0.4).timeout
	ShaderManager.deactivate_error()
	await get_tree().create_timer(0.2).timeout
	ShaderManager.activate_error()
	await get_tree().create_timer(0.4).timeout
	ShaderManager.deactivate_error()
	await get_tree().create_timer(0.1).timeout
	
	timing_bar.deactivate()
	game_loop_container.hide_visuals()
	
	match won:
		true:
			terminal_bg.show_win()
			SoundManager.play_success()
		false:
			terminal_bg.show_fail()
			SoundManager.play_fail()
	
	# TODO: Replace with waiting for input or something
	await get_tree().create_timer(5.0).timeout
	game_done.emit(won)
