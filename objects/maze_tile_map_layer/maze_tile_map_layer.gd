class_name MazeTileMapLayer extends TileMapLayer

enum INFO {
	StartPos = 0,
	ButtonPos = 1
}

enum TILES {
	Floor = 0,
	Wall = 1
}

@export var field_size: Vector2i = Vector2i(35, 15)
@export var button_field_size: Vector2i = Vector2i(6, 4)

@export var DIRECTIONS: Array[Vector2i] = [Vector2i(-1, 0), Vector2i(0, 1), Vector2i(1, 0), Vector2i(0, -1)]
@export var DIRECTIONS_CHECK: Array[Vector2i] = [Vector2i(-1, 0), Vector2i(0, 1), Vector2i(1, 0), Vector2i(0, -1), Vector2i(-1, -1), Vector2i(1, 1), Vector2i(1, -1), Vector2i(-1, 1)]

@export var button_pos : Vector2i = Vector2i.ZERO

var grid: Dictionary[Vector2i, TILES] = {}


func init_grid() -> void:
	for y in field_size.y:
		var pos: Vector2i
		for x in field_size.x:
			pos = Vector2i(x, y)
			grid[pos] = TILES.Wall

func generate() -> Dictionary[int, Vector2]:
	init_grid()
	
	var rand_button_pos: Vector2i = Vector2i(randi_range(12, 20), randi_range(5, 7))
	button_pos = rand_button_pos
	for y in button_field_size.y:
		for x in button_field_size.x:
			var pos: Vector2i = Vector2i(x, y) + rand_button_pos
			grid[pos] = TILES.Floor
	
	var current_pos: Vector2i = Vector2i(rand_button_pos.x - 1, rand_button_pos.y + 2)
	var prev_positions: Array[Vector2i] = [current_pos]
	grid[current_pos] = TILES.Floor
	while not prev_positions.is_empty():
		var neighbor_array: Array[Vector2i] = valid_neighbors(current_pos)
		if neighbor_array:
			current_pos = neighbor_array.pick_random()
			grid[current_pos] = TILES.Floor
			prev_positions.append(current_pos)
		else:
			if not prev_positions.is_empty():
				current_pos = prev_positions.pop_back()
			else:
				break
	
	for x in field_size.x:
		var pos: Vector2i = Vector2i(x, 1)
		if grid[pos] == TILES.Floor:
			grid[Vector2i(x, 0)] = TILES.Floor
			break
	
	print_maze()
	draw_ui()
	
	return {
		INFO.StartPos : Vector2.ZERO,
		INFO.ButtonPos: (grid_to_ui(button_pos - Vector2i(1, 1)) + grid_to_ui(button_pos + button_field_size)) / 2.0
	}

func valid_neighbors(pos: Vector2i) -> Array[Vector2i]:
	var neighbors: Array[Vector2i] = []
	
	for dir in DIRECTIONS:
		var neigbor: Vector2i = pos + dir
		if grid.has(neigbor) and grid[neigbor] == TILES.Wall and valid_neighbor_neighbors(neigbor):
				neighbors.append(neigbor)
	
	return neighbors

func valid_neighbor_neighbors(pos: Vector2i) -> bool:
	var count: int = 0
	
	for dir in DIRECTIONS_CHECK:
		var neigbor: Vector2i = pos + dir
		if grid.has(neigbor) and grid[neigbor] == TILES.Wall:
				count += 1
	
	return (count >= 6)

func print_maze() -> void:
	for y in field_size.y:
		var row: Array[TILES] = []
		for x in field_size.x:
			var pos: Vector2i = Vector2i(x, y)
			row.append(grid.get(pos))
		print(row)

#region UI

func grid_to_ui(pos: Vector2i) -> Vector2:
	return map_to_local(pos)

func draw_ui() -> void:
	var tile_array: Array[Vector2i]
	
	clear()
	
	for tile in grid:
		if grid[tile] == TILES.Wall:
			tile_array.append(tile)
			set_cell(tile, 0, Vector2i(1, 1))
	

#endregion
