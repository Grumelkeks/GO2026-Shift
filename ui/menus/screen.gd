class_name Screen extends Control

enum STATES { #State? This? State? Hit the road dude that ain't no state property, this is priiiivate propertyyyy.
	Desktop = 0,
	Terminal = 1,
	Game = 2,
}

@export var LOST_TEXT = "
STATE! THIS! STATE! Hit the road dude.
"

@export var WON_TEXT = "
STATE! THIS! STATE! Yes this is state property.
"

@onready var terminal: Terminal = %Terminal
@onready var hacking_game: HackingGame = %HackingGame
@onready var minigame_pop_up: MinigamePopUp = %MinigamePopUp
@onready var effect_camera_2d: EffectCamera2D = %EffectCamera2D
@onready var desktop: Desktop = %Desktop

@onready var fake_cursor_spawn_marker: FakeCursorSpawnMarker = %FakeCursorSpawnMarker

var prev_state : STATES
var state : STATES = STATES.Desktop:
	set(new_state):
		prev_state = state
		state = new_state
		match state:
			STATES.Desktop:
				deactivate_all()
				activate_container(desktop)
				MusicManager.switch_music(MusicManager.CLIPS.Desktop)
			STATES.Terminal:
				deactivate_all()
				activate_container(terminal)
			STATES.Game:
				deactivate_all()
				activate_container(hacking_game)
				# Silent as buildup
				MusicManager.switch_music(MusicManager.CLIPS.Silence)

var minigame_pop_up_open: bool = false:
	set(new_value):
		minigame_pop_up_open = new_value
		if minigame_pop_up_open:
			match state:
				STATES.Desktop:
					desktop.process_mode = Node.PROCESS_MODE_DISABLED
				STATES.Terminal:
					terminal.process_mode = Node.PROCESS_MODE_DISABLED
				STATES.Game:
					hacking_game.process_mode = Node.PROCESS_MODE_DISABLED
			activate_container(minigame_pop_up)
			MusicManager.switch_music(MusicManager.CLIPS.Minigame)
		else:
			match state:
				STATES.Desktop:
					desktop.process_mode = Node.PROCESS_MODE_INHERIT
					MusicManager.switch_music(MusicManager.CLIPS.Desktop)
				STATES.Terminal:
					terminal.process_mode = Node.PROCESS_MODE_INHERIT
				STATES.Game:
					hacking_game.process_mode = Node.PROCESS_MODE_INHERIT
					MusicManager.switch_music(MusicManager.CLIPS.Game)
			

func _ready() -> void:
	desktop.app_pressed.connect(on_desktop_app_pressed)
	
	connect_hacking_game()
	connect_terminal()
	hacking_game.game_done.connect(on_game_done)
	connect_minigame_pop_up()
	
	fake_cursor_spawn_marker.update()
	state = STATES.Desktop

func on_desktop_app_pressed(app_name: String) -> void:
	match app_name:
		"hack.exe", "g":
			hacking_game.set_mode(HackingGame.MODES.Normal)
			state = STATES.Game
		"admin.exe", "a":
			hacking_game.set_mode(HackingGame.MODES.Admin)
			state = STATES.Game
		"Maze", "m":
			on_switch_to_minigame("Maze")
		"ButtonShift", "bs":
			on_switch_to_minigame("ButtonShift")
		"Buttons", "b":
			on_switch_to_minigame("Buttons")
		"ButtonsEscape", "be":
			on_switch_to_minigame("ButtonsEscape")
		"SlidePuzzle", "sp":
			on_switch_to_minigame("SlidePuzzle")
		"ShiftingCups", "sc":
			on_switch_to_minigame("ShiftingCups")
		"CaesarShift", "cs":
			on_switch_to_minigame("CaesarShift")
		"SlidingFloor", "sf":
			on_switch_to_minigame("SlidingFloor")
		"Tower", "t":
			on_switch_to_minigame("Tower")
		"scores.txt":
			desktop.txt_app_pop_up_window.open()
		"credits.mp4":
			desktop.credits_app_pop_up_window.open()
		"Browser":
			desktop.browser_app_pop_up_window.open()
		"Settings":
			desktop.settings_app_pop_up_window.open()
		"Einstein Files":
			desktop.files_app_pop_up_window.open()
		_:
			push_error("'%s' not yet set up!" % [app_name])

func connect_hacking_game() -> void:
	hacking_game.sticky_key_activate.connect(on_switch_to_minigame)
	hacking_game.sticky_key_progress_changed.connect(func(progress: float): effect_camera_2d.camera_shake(progress * progress * 4.0, 0.05))

func connect_terminal() -> void:
	terminal.switch_to_game.connect(on_terminal_switch_to_game)
	terminal.switch_to_minigame.connect(on_switch_to_minigame)

func connect_minigame_pop_up() -> void:
	minigame_pop_up.done.connect(on_minigame_done)
	minigame_pop_up.status_changed.connect(on_minigame_pop_up_status_changed)

func activate_container(container: Node) -> void:
	container.activate()

func deactivate_container(container: Node) -> void:
	container.deactivate()

func deactivate_all() -> void:
	deactivate_container(terminal)
	deactivate_container(hacking_game)
	deactivate_container(desktop)

func on_terminal_switch_to_game() -> void:
	state = STATES.Game

func on_switch_to_minigame(minigame_name: String = "") -> void:
	minigame_pop_up_open = true
	minigame_pop_up.open(minigame_name)

func on_game_done(won: bool) -> void:
	match won:
		true:
			match hacking_game.current_mode:
				HackingGame.MODES.Normal:
					GlobalVariables.game_won = true
					desktop.sticky_note_app_pop_up_window.complete_task(StickyKeyAppPopUpWindow.TASKS.Hack)
				HackingGame.MODES.Admin:
					desktop.sticky_note_app_pop_up_window.show_task(StickyKeyAppPopUpWindow.TASKS.Files)
					GlobalVariables.admin_game_won = true
					desktop.sticky_note_app_pop_up_window.complete_task(StickyKeyAppPopUpWindow.TASKS.InfHack)
		false:
			match hacking_game.current_mode:
				HackingGame.MODES.Admin:
					desktop.sticky_note_app_pop_up_window.show_task(StickyKeyAppPopUpWindow.TASKS.Files)
	state = prev_state

func on_minigame_done(won: bool) -> void:
	if not won:
		hacking_game.minigame_failed()
	minigame_pop_up.close()

func on_minigame_pop_up_status_changed(status: MinigamePopUp.STATUS) -> void:
	match status:
		MinigamePopUp.STATUS.CLOSED:
			minigame_pop_up_open = false
