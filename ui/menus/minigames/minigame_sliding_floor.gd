class_name MinigameSlidingFloor extends Minigame

@export var min_grid_size: Vector2i = Vector2i(6, 6)
@export var min_needed_steps: int = 3

@onready var sliding_floor_tile_map_layer: SlidingFloorTileMapLayer = %SlidingFloorTileMapLayer
@onready var yes_fake_button: FakeButton = %YesFakeButton

func _ready() -> void:
	super()
	sliding_floor_tile_map_layer.done.connect(on_sliding_floor_done)
	yes_fake_button.pressed.connect(on_sliding_floor_done.bind(false))
	_center_sliding_floor()
	sliding_floor_tile_map_layer.create_puzzle()

func _set_difficulty(number : int) -> void:
	var extra_grid_size: Vector2i = clamp(Vector2i(number * 2, number * 2), Vector2i(0, 0), Vector2i(8, 8))
	sliding_floor_tile_map_layer.grid_size = min_grid_size + extra_grid_size
	var extra_needed_steps : int = clamp(number, 0, 5)
	sliding_floor_tile_map_layer.needed_steps = min_needed_steps + extra_needed_steps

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
