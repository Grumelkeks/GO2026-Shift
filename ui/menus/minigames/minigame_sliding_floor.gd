class_name MinigameSlidingFloor extends Minigame

@onready var sliding_floor_tile_map_layer: SlidingFloorTileMapLayer = %SlidingFloorTileMapLayer
@onready var maze_fake_button: FakeButton = %MazeFakeButton

func _ready() -> void:
	super()
	sliding_floor_tile_map_layer.done.connect(on_sliding_floor_done)
	maze_fake_button.pressed.connect(on_sliding_floor_done.bind(false))
	_center_sliding_floor()
	sliding_floor_tile_map_layer.create_puzzle()

func _set_difficulty(number : int) -> void:
	sliding_floor_tile_map_layer.grid_size = clamp(Vector2i(number * 2, number * 2), Vector2i(6, 6), Vector2i(18, 18))
	sliding_floor_tile_map_layer.needed_steps = clamp(number, 3, 12)
	print(sliding_floor_tile_map_layer.grid_size)
	print(sliding_floor_tile_map_layer.needed_steps)

func _center_sliding_floor() -> void:
	var sliding_floor_top_center : Vector2 = sliding_floor_tile_map_layer.get_ui_size() / 2
	var own_top_center: Vector2 = size / 2
	sliding_floor_tile_map_layer.position =  own_top_center - sliding_floor_top_center
	sliding_floor_tile_map_layer.position.y -= 16

func on_sliding_floor_done(did_win: bool) -> void:
	if did_win:
		_won()
	else:
		_lost()
