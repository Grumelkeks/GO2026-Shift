extends Minigame

@onready var no_button: FakeButton = %NoButton
@onready var maze_tile_map_layer: MazeTileMapLayer = %MazeTileMapLayer

func _ready() -> void:
	super()
	no_button.pressed.connect(func(): _won())
	maze_tile_map_layer.generate()
	no_button.global_position = maze_tile_map_layer.to_global(maze_tile_map_layer.get_button_pos())
	fake_cursor_spawn_marker.set_pos(maze_tile_map_layer.to_global(maze_tile_map_layer.get_start_pos()))

func _set_difficulty(number : int) -> void:
	printerr("Maze PopUp not yet resizing with maze size!")
	maze_tile_map_layer.set_difficulty(number)
