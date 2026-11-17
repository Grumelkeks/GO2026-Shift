class_name ScrollContainerGameLoop extends ScrollContainer

@onready var game_loop_container: GameLoopContainer = %GameLoopContainer

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_DISABLED

func _process(_delta: float) -> void:
	if game_loop_container.hacking_array.is_empty():
		return
	ensure_control_visible(game_loop_container.hacking_array.back())
#
#func activate() -> void:
	#game_loop_container.setup()
	#process_mode = Node.PROCESS_MODE_INHERIT
	#visible = true
#
#func deactivate() -> void:
	#process_mode = Node.PROCESS_MODE_DISABLED
	#visible = false
