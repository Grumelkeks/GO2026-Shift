class_name Screen extends Control

enum STATES { #State? This? State? Hit the road dude that ain't no state property, this is priiiivate propertyyyy.
	Term = 0,
	Game = 1,
	MiniGame = 2
}

@onready var sticky_key_manager: StickyKeyManager = %StickyKeyManager

@onready var terminal: Terminal = %Terminal
@onready var scroll_container_game_loop: ScrollContainerGameLoop = $MarginContainer/ScrollContainerGameLoop
@onready var minigame_pop_up: MinigamePopUp = %MinigamePopUp
@onready var effect_camera_2d: EffectCamera2D = %EffectCamera2D

@onready var fake_cursor_spawn_marker: FakeCursorSpawnMarker = %FakeCursorSpawnMarker

var prev_state : STATES
var state : STATES = STATES.Term:
	set(new_state):
		prev_state = state
		state = new_state
		match state:
			STATES.Term:
				deactivate_all()
				activate_container(terminal)
			STATES.Game:
				if prev_state == STATES.Term: #previous state
					scroll_container_game_loop.game_loop_container.setup()
				deactivate_all()
				activate_container(scroll_container_game_loop)
			STATES.MiniGame:
				scroll_container_game_loop.process_mode = Node.PROCESS_MODE_DISABLED
				minigame_pop_up.process_mode = Node.PROCESS_MODE_INHERIT
				minigame_pop_up.open()

const LOST_TEXT = "
STATE! THIS! STATE! Hit the road dude.
"

const WON_TEXT = "
STATE! THIS! STATE! Yes this is state property.
"

func _ready() -> void:
	fake_cursor_spawn_marker.update()
	state = STATES.Term
	
	connect_sticky_key_manager()
	connect_terminal()
	scroll_container_game_loop.game_loop_container.done.connect(on_game_done)
	connect_minigame_pop_up()

func connect_sticky_key_manager() -> void:
	sticky_key_manager.activate.connect(on_sticky_key_manager_active)
	sticky_key_manager.progress_changed.connect(func(progress: float): effect_camera_2d.camera_shake(progress * progress * 4.0, 0.05))

func connect_terminal() -> void:
	terminal.switch_to_game.connect(on_terminal_switch_to_game)
	terminal.switch_to_minigame.connect(on_terminal_switch_to_minigame)

func connect_minigame_pop_up() -> void:
	minigame_pop_up.done.connect(on_minigame_done)
	minigame_pop_up.status_changed.connect(on_minigame_pop_up_status_changed)

func activate_container(container: Node) -> void:
	container.process_mode = Node.PROCESS_MODE_INHERIT
	container.visible = true

func deactivate_container(container: Node) -> void:
	container.process_mode = Node.PROCESS_MODE_DISABLED
	container.visible = false

func deactivate_all() -> void:
	deactivate_container(terminal)
	deactivate_container(scroll_container_game_loop)

func on_sticky_key_manager_active() -> void:
	match state:
		STATES.Game:
			state = STATES.MiniGame
		_:
			return

func on_terminal_switch_to_game() -> void:
	state = STATES.Game

func on_terminal_switch_to_minigame(minigame_name: String) -> void:
	state = STATES.MiniGame
	minigame_pop_up.open(minigame_name)

func on_game_done(won: bool) -> void:
	state = STATES.Term
	match won:
		true:
			terminal.history_container.add_animated_history_line(WON_TEXT)
		false:
			terminal.history_container.add_animated_history_line(LOST_TEXT)

func on_minigame_done(won: bool) -> void:
	print(won)
	minigame_pop_up.close()

func on_minigame_pop_up_status_changed(status: MinigamePopUp.STATUS) -> void:
	match status:
		MinigamePopUp.STATUS.CLOSED:
			state = prev_state
