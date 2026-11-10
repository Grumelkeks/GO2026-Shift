class_name Screen extends Control

enum STATES { #State! This! State! Hit the road dude that ain't no state property, this is priiiivate propertyyyy.
	Term = 0,
	Game = 1,
	MiniGame = 2
}

@onready var sticky_key_manager: StickyKeyManager = %StickyKeyManager

@onready var terminal: Terminal = %Terminal
@onready var scroll_container_game_loop: ScrollContainerGameLoop = $MarginContainer/ScrollContainerGameLoop

const MINIGAME_POP_UP = preload("uid://bcak5mp18dghp")

var state : STATES = STATES.Term:
	set(new_state):
		match new_state:
			STATES.Term:
				deactivate_all()
				activate_container(terminal)
			STATES.Game:
				if state == STATES.Term: #previous state
					scroll_container_game_loop.game_loop_container.setup()
				deactivate_all()
				activate_container(scroll_container_game_loop)
			STATES.MiniGame:
				deactivate_all()
		state = new_state

var minigame_pop_up : MinigamePopUp

const LOST_TEXT = "
STATE! THIS! STATE! Hit the road dude.
"

const WON_TEXT = "
STATE! THIS! STATE! Yes this is state property.
"

func _ready() -> void:
	state = STATES.Term
	
	sticky_key_manager.activate.connect(on_sticky_key_manager_active)
	
	terminal.switch_to_game.connect(on_terminal_switch_to_game)
	
	scroll_container_game_loop.game_loop_container.done.connect(on_game_done)

func activate_container(container: Node) -> void:
	container.process_mode = Node.PROCESS_MODE_INHERIT
	container.visible = true

func deactivate_all() -> void:
	terminal.process_mode = Node.PROCESS_MODE_DISABLED
	terminal.visible = false
	scroll_container_game_loop.process_mode = Node.PROCESS_MODE_DISABLED
	scroll_container_game_loop.visible = false

func on_sticky_key_manager_active() -> void:
	match state:
		STATES.Game:
			state = STATES.MiniGame
			minigame_pop_up = MINIGAME_POP_UP.instantiate()
			add_child(minigame_pop_up)
			minigame_pop_up.done.connect(on_minigame_done)
			#get_tree().paused = true
		_:
			return

func on_game_done(won: bool) -> void:
	state = STATES.Term
	match won:
		true:
			terminal.history_container.add_animated_history_line(WON_TEXT)
		false:
			terminal.history_container.add_animated_history_line(LOST_TEXT)

func on_minigame_done(_won: bool) -> void:
	state = STATES.Game
	minigame_pop_up.delete()

func on_terminal_switch_to_game() -> void:
	state = STATES.Game
