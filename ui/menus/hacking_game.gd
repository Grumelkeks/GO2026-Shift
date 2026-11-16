extends Control

@onready var margin_container: MarginContainer = $MarginContainer
@onready var game_loop_container: GameLoopContainer = %GameLoopContainer
@onready var scroll_container_game_loop: ScrollContainerGameLoop = %ScrollContainerGameLoop
@onready var tutorial_pop_up: PopUpWindow = $TutorialPopUp

var first_time = true

func activate() -> void:
	process_mode = Node.PROCESS_MODE_INHERIT
	visible = true
	game_loop_container.setup()
	
	if first_time:
		tutorial_pop_up.open()
		await tutorial_pop_up.tutorial_finished
		first_time = false
	
	# TODO: Only start game after Pop Up closes

func deactivate() -> void:
	process_mode = Node.PROCESS_MODE_DISABLED
	visible = false
