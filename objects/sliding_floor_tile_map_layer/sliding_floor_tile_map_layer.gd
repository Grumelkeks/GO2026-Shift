class_name SlidingFloorTileMapLayer extends TileMapLayer

signal done(won: bool)

enum DIRS {
	Up,
	Left,
	Down,
	Right,
}

enum TILES {
	Floor = 0,
	Wall = 1,
	Tile = 2,
	End = 3,
}

@export_category("Internal")
## Always set grid_size and needed_steps together! If needed_steps is to high grid won't generate!
@export var grid_size: Vector2i = Vector2i(16, 16)
@export var needed_steps: int = 5
@export var max_tries: int = 100

@export var dirs: Dictionary[DIRS, Vector2i] = {
	DIRS.Up: Vector2i.UP,
	DIRS.Left: Vector2i.LEFT,
	DIRS.Down: Vector2i.DOWN,
	DIRS.Right: Vector2i.RIGHT,
}

@export var opposite_dirs: Dictionary[DIRS, DIRS] = {
	DIRS.Up: DIRS.Down,
	DIRS.Left: DIRS.Right,
	DIRS.Down: DIRS.Up,
	DIRS.Right: DIRS.Left,
}

@onready var slide_floor_fake_button: SlideFloorFakeButton = %SlideFloorFakeButton
@onready var rewind_button: FakeButton = %RewindButton

var grid: Dictionary[Vector2i, TILES] = {}
var start_pos: Vector2i
var goal_pos: Vector2i

func _ready() -> void:
	slide_floor_fake_button.move_direction.connect(on_move_direction)
	slide_floor_fake_button.move_ghost_direction.connect(on_move_ghost_direction)
	
	rewind_button.pressed.connect(on_rewind_pressed)

func on_rewind_pressed() -> void:
	create_puzzle()

func on_move_direction(dir: DIRS) -> void:
	slide_tile_and_update(grid.find_key(TILES.Tile), dir)

func on_move_ghost_direction(dir: DIRS) -> void:
	var pos: Vector2 = _grid_to_ui(slide_tile(grid.find_key(TILES.Tile), dir)) - slide_floor_fake_button.position
	slide_floor_fake_button.set_ghost_pos(pos , 0.05)

func reset_grid() -> void:
	grid.clear()
	for y in grid_size.y:
		var pos: Vector2i
		for x in grid_size.x:
			pos = Vector2i(x, y)
			if x == 0 or x == grid_size.x - 1 or y == 0 or y == grid_size.y - 1:
				grid[pos] = TILES.Wall
			else:
				grid[pos] = TILES.Floor

func create_puzzle() -> void:
	for attempt in max_tries:
		reset_grid()
		if try_generate():
			grid[start_pos] = TILES.Tile
			grid[goal_pos] = TILES.End
			_draw_ui()
			return
	push_error("Couldn't generate Sliding Floor: Either needed_steps is to high or the grid_size to small!")

func try_generate() -> bool:
	var pos := Vector2i(randi_range(1, grid_size.x - 2), randi_range(1, grid_size.y - 2))
	start_pos = pos
	# floor_tiles that can't be set to walls
	var fixed_floor_tiles: Array[Vector2i] = [pos]
	var prev_dir: DIRS
	
	var step: Vector2i
	for i in needed_steps:
		# list of all valid movements with the step count Array[Array[DIRS, int]]
		var valid_dir_steps: Array[Array] = []
		for dir in DIRS.values():
			if prev_dir and (dir == prev_dir or dir == opposite_dirs[prev_dir]):
				continue
			
			step = dirs[dir]
			var steps: int = 0
			var cur: Vector2i = pos
			while grid[cur + step] != TILES.Wall:
				steps += 1
				cur += step
				var wall_pos := cur + step
				if grid[wall_pos] == TILES.Wall or not fixed_floor_tiles.has(wall_pos):
					valid_dir_steps.append([dir, steps])
				
		if valid_dir_steps.is_empty():
			return false
		
		var picked_dir_steps: Array = valid_dir_steps.pick_random()
		step = dirs[picked_dir_steps[0]]
		for s in picked_dir_steps[1]:
			pos += step
			fixed_floor_tiles.append(pos)
		grid[pos + step] = TILES.Wall
		prev_dir = picked_dir_steps[0]
	
	goal_pos = pos
	
	return bfs(start_pos).get(goal_pos, -1) == needed_steps

#Actually using stuff from the cs classes is insane
func bfs(start: Vector2i) -> Dictionary:
	var dist: Dictionary[Vector2i, int] = {start: 0}
	var queue: Array[Vector2i] = [start]
	var head: int = 0
	while head < queue.size():
		var p: Vector2i = queue[head]
		head += 1
		for dir in DIRS.values():
			var n: Vector2i = slide_tile(p, dir)
			if not dist.has(n):
				dist[n] = dist[p] + 1
				queue.append(n)
	return dist

func slide_tile(pos: Vector2i, dir: DIRS) -> Vector2i:
	var step: Vector2i = dirs[dir]
	while grid[pos + step] != TILES.Wall:
		pos += step
	return pos

func slide_tile_and_update(pos: Vector2i, dir: DIRS) -> void:
	var new_pos: Vector2i = slide_tile(pos, dir)
	grid[pos] = TILES.Floor
	grid[new_pos] = TILES.Tile
	_draw_ui(0.2)
	await slide_floor_fake_button.move_completed
	check_win(new_pos)

func check_win(new_pos: Vector2i) -> void:
	if new_pos == goal_pos:
		done.emit(true)

func print_grid() -> void:
	for y in grid_size.y:
		var row: Array[TILES] = []
		for x in grid_size.x:
			var pos: Vector2i = Vector2i(x, y)
			row.append(grid.get(pos))
		print(row)
	print("---------------------")

#region UI

func _grid_to_ui(pos: Vector2i) -> Vector2:
	return map_to_local(pos)

func get_ui_size() -> Vector2:
	return _grid_to_ui(grid_size)

func _draw_ui(duration: float = 0.0) -> void:
	var tile_array: Array[Vector2i]
	clear()
	for tile in grid:
		if grid[tile] == TILES.Wall:
			tile_array.append(tile)
			set_cell(tile, 0, Vector2i(0, 0))
		if grid[tile] == TILES.End:
			set_cell(tile, 0, Vector2i(0, 1))
		if grid[tile] == TILES.Tile:
			slide_floor_fake_button.set_pos(_grid_to_ui(tile), duration) 
			#set_cell(tile, 0, Vector2i(0, 2))
	#set_cells_terrain_connect(tile_array, 0, 0)

#endregion UI
