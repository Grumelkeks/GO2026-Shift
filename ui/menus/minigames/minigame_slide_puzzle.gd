class_name MinigameSlidePuzzle extends Minigame

signal grid_changed

@export_category("Internal")
@export var grid_size: Vector2i = Vector2i(4, 4)
@export var scramble_count: int = 20

@export_category("UI")
@export var tile_distance: float = 2.0

const SLIDE_PUZZLE_FAKE_BUTTON = preload("uid://t47kykeyeoky")
const DIRS : Array[Vector2i] = [Vector2i.UP, Vector2i.LEFT, Vector2i.DOWN, Vector2i.RIGHT]

@onready var nine_patch_rect: NinePatchRect = %NinePatchRect
@onready var yes_button: FakeButton = %YesButton

var idx_air : int = (grid_size.x * grid_size.y) - 1
var grid: Dictionary[Vector2i, int] = {}

var tween: Tween

func _ready() -> void:
	super()
	yes_button.pressed.connect(func(): _lost())
	grid_changed.connect(_on_grid_changed)
	
	_init_grid()
	while _check_grid_correct():
		scramble(scramble_count)
	_init_ui_grid()

#region internal logic
func _init_grid() -> void:
	var idx: int = 0
	for y in grid_size.y:
		for x in grid_size.x:
			var pos: Vector2i = Vector2i(x, y)
			grid.set(pos, idx)
			idx += 1

func scramble(count: int) -> void:
	for i in count:
		var air_pos: Vector2i = grid.find_key(idx_air)
		swap_with_random(air_pos)

func swap_with_random(pos: Vector2i) -> bool:
	var local_dirs: Array[Vector2i] = DIRS.duplicate()
	local_dirs.shuffle()
	while not local_dirs.is_empty():
		var neighbor_pos: Vector2i = pos + local_dirs.pop_back()
		if grid.has(neighbor_pos):
			return swap_tiles(pos, neighbor_pos)
	return false

func swap_with_air(idx: int) -> bool:
	var pos: Vector2i = grid.find_key(idx)
	for dir in DIRS:
		var neighbor_pos : Vector2i = pos + dir
		if grid.get(neighbor_pos) == idx_air:
			return swap_tiles(pos, neighbor_pos)
	return false

func swap_tiles(from: Vector2i, to: Vector2i) -> bool:
	if not grid.has(from) or not grid.has(to):
		return false
	var from_idx = grid[from]
	grid[from] = grid[to]
	grid[to] = from_idx
	#grid_changed.emit()
	return true

func print_grid() -> void:
	var row: String = ""
	for x in grid_size.x:
		row += "-"
	print(row)
	for x in grid_size.x:
		row = ""
		for y in grid_size.y:
			var pos: Vector2i = Vector2i(x, y)
			row += str(grid.get(pos), ",")
		print(row)

func _check_grid_correct() -> bool:
	var running_idx : int = 0
	for y in grid_size.y:
		for x in grid_size.x:
			var pos: Vector2i = Vector2i(x, y)
			if not grid.get(pos) == running_idx:
				return false
			running_idx += 1
	return true

func _on_grid_changed() -> void:
	if not _check_grid_correct():
		return #grid not solved
	
	#grid correctly solved
	_won()
#endregion

#region ui
func grid_pos_to_ui_pos(tile_pos: Vector2i) -> Vector2:
	return (tile_pos * (SlidePuzzleFakeButton.size + tile_distance)) + Vector2(SlidePuzzleFakeButton.size/2, SlidePuzzleFakeButton.size/2) + Vector2(tile_distance * 2, tile_distance * 2)

func _init_nine_patch_rect() -> void:
	nine_patch_rect.custom_minimum_size = grid_size * (SlidePuzzleFakeButton.size + tile_distance) + Vector2(tile_distance * 3, tile_distance * 3)
	
func _init_ui_grid() -> void:
	_init_nine_patch_rect()
	for tile_pos in grid.keys():
		var tile_idx: int = grid.get(tile_pos)
		if tile_idx == idx_air:
			continue
		var tile: SlidePuzzleFakeButton = SLIDE_PUZZLE_FAKE_BUTTON.instantiate()
		tile.pressed.connect(_on_tile_pressed.bind(tile_idx, tile))
		tile.position = grid_pos_to_ui_pos(tile_pos)
		nine_patch_rect.add_child(tile)
		tile.set_number_label_text(str(tile_idx))
		tile.initialize_slide_button(tile_idx, tile_pos, grid_size)

func _on_tile_pressed(idx: int, tile: SlidePuzzleFakeButton) -> void:
	SoundManager.whoosh_player.play()
	var worked: bool = swap_with_air(idx)
	if not worked:
		return #maybe play "doesn't work sound" here
	
	var new_tile_pos: Vector2i = grid.find_key(idx)
	_reset_tween()
	tween.tween_property(tile, "position", grid_pos_to_ui_pos(new_tile_pos), 0.2)
	tween.finished.connect(on_tile_tween_finished)

func on_tile_tween_finished() -> void:
	grid_changed.emit()

func _reset_tween(ease_type: Tween.EaseType = Tween.EaseType.EASE_IN_OUT, trans_type: Tween.TransitionType = Tween.TransitionType.TRANS_SINE) -> void:
	tween = create_tween().parallel().set_ease(ease_type).set_trans(trans_type)
#endregion
