class_name ScrollContainerGameLoop extends ScrollContainer

@onready var game_loop_container: GameLoopContainer = %GameLoopContainer

func _process(_delta: float) -> void:
	ensure_control_visible(game_loop_container.hacking_array.back())
