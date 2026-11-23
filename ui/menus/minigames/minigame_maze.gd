extends Minigame

@onready var no_button: FakeButton = %NoButton
@onready var yes_button: FakeButton = %YesButton
@onready var maze_tile_map_layer: MazeTileMapLayer = %MazeTileMapLayer

func _ready() -> void:
	super()
	MouseManager.enable_cursor_big_shape()
	no_button.pressed.connect(func(): _won())
	yes_button.pressed.connect(func(): _lost())
	init_maze()

func init_maze() -> void:
	maze_tile_map_layer.generate()
	_center_maze()
	no_button.global_position = maze_tile_map_layer.to_global(maze_tile_map_layer.get_button_pos())
	fake_cursor_spawn_marker.set_pos(maze_tile_map_layer.to_global(maze_tile_map_layer.get_start_pos()))

func _center_maze() -> void:
	var extents = maze_tile_map_layer.get_extents()
	var maze_top_center = (extents["top_left"].x + extents["top_right"].x) / 2
	var own_top_center = size.x / 2
	maze_tile_map_layer.position.x =  own_top_center - maze_top_center
	if maze_tile_map_layer.field_size.y <= 15:
		maze_tile_map_layer.position.y = 32

# Not used currently, doesn't work
#func _resize_pop_up() -> void:
	#var extents = maze_tile_map_layer.get_extents()
	#print(extents)
	#var width = (extents["top_right"].x - extents["bottom_left"].x)
	#var height = (extents["bottom_left"].y - extents["top_right"].y)
	#if width > size.x - 8:
		#print(width)
		#size.x = width + 8
	#if height > size.y - 8:
		#print(height)
		#size.y = height + 8

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_accept"):
		init_maze()

func _set_difficulty(number : int) -> void:
	printerr("Maze PopUp not yet resizing with maze size!")
	maze_tile_map_layer.set_difficulty(number)

func _won() -> void:
	MouseManager.disable_cursor_big_shape()
	super()

func _lost() -> void:
	MouseManager.disable_cursor_big_shape()
	super()
