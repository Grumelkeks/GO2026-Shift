extends TileMapLayer
class_name MazeTileMapLayer 

enum TILES {
	Floor = 0,
	Wall = 1
}

@export var field_size: Vector2i = Vector2i(35, 15)
@export var button_field_size: Vector2i = Vector2i(6, 4)

@export var DIRECTIONS: Array[Vector2i] = [Vector2i(-1, 0), Vector2i(0, 1), Vector2i(1, 0), Vector2i(0, -1)]
@export var DIRECTIONS_CHECK: Array[Vector2i] = [Vector2i(-1, 0), Vector2i(0, 1), Vector2i(1, 0), Vector2i(0, -1), Vector2i(-1, -1), Vector2i(1, 1), Vector2i(1, -1), Vector2i(-1, 1)]

var button_pos_int : Vector2i = Vector2i.ZERO
var start_pos : Vector2 = Vector2.ZERO
var button_pos : Vector2 = Vector2.ZERO

var grid: Dictionary[Vector2i, TILES] = {}

func generate() -> void:
	_init_grid()
	_generate_button_area()
	_generate_maze_simple()
	_draw_ui()
	
	start_pos = Vector2.ZERO
	button_pos = (_grid_to_ui(button_pos_int - Vector2i(1, 1)) + \
				  _grid_to_ui(button_pos_int + button_field_size)) / 2.0

func set_difficulty(number : int) -> void:
	var extra_size_x = clamp(floor(float(number)/4), 0, 12) # arbitrary numbers for now
	var extra_size_y = ceil(extra_size_x * 0.6)
	field_size += Vector2i(extra_size_x, extra_size_y)

func _init_grid() -> void:
	for y in field_size.y:
		var pos: Vector2i
		for x in field_size.x:
			pos = Vector2i(x, y)
			grid[pos] = TILES.Wall

func _generate_button_area() -> void:
	var rand_button_pos: Vector2i = Vector2i(randi_range(12, 20), randi_range(5, 7))
	button_pos_int = rand_button_pos
	for y in button_field_size.y:
		for x in button_field_size.x:
			var pos: Vector2i = Vector2i(x, y) + rand_button_pos
			grid[pos] = TILES.Floor

func _generate_maze_simple() -> void:
	var current_pos: Vector2i = Vector2i(button_pos_int.x - 1, button_pos_int.y + 2)
	var prev_positions: Array[Vector2i] = [current_pos]
	grid[current_pos] = TILES.Floor
	while not prev_positions.is_empty():
		var neighbor_array: Array[Vector2i] = _valid_neighbors(current_pos)
		if neighbor_array:
			current_pos = neighbor_array.pick_random()
			grid[current_pos] = TILES.Floor
			prev_positions.append(current_pos)
		else:
			if not prev_positions.is_empty():
				current_pos = prev_positions.pop_back()
			else:
				break
	
	_generate_opening()

func _generate_opening():
	var start_axis = randi_range(0, 1)
	var start_side = randi_range(0, 1)
	var start_point = 0
	match start_axis:
		0: # Top/Bottom
			start_point = randi_range(0, field_size.x - 1)
			var wall
			var core
			
			match start_side:
				0: # Top
					wall = 0
					core = 1
				1: # Bottom
					wall = field_size.y - 1
					core = field_size.y -2
			
			for x in field_size.x:
				var new_x = (x + start_point) % (field_size.x - 1)
				var pos: Vector2i = Vector2i(new_x, core)
				if grid[pos] == TILES.Floor:
					grid[Vector2i(new_x, wall)] = TILES.Floor
					break
		
		1: # Left/Right
			start_point = randi_range(0, field_size.y - 1)
			var wall
			var core
			
			match start_side:
				0: # Top
					wall = 0
					core = 1
				1: # Bottom
					wall = field_size.x - 1
					core = field_size.x -2
			
			for y in field_size.y:
				var new_y = (y + start_point) % (field_size.y - 1)
				var pos: Vector2i = Vector2i(core, new_y)
				if grid[pos] == TILES.Floor:
					grid[Vector2i(wall, new_y)] = TILES.Floor
					break

func _valid_neighbors(pos: Vector2i) -> Array[Vector2i]:
	var neighbors: Array[Vector2i] = []
	
	for dir in DIRECTIONS:
		var neigbor: Vector2i = pos + dir
		if grid.has(neigbor) and grid[neigbor] == TILES.Wall and _valid_neighbor_neighbors(neigbor):
				neighbors.append(neigbor)
	
	return neighbors

func _valid_neighbor_neighbors(pos: Vector2i) -> bool:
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

func get_config() -> Dictionary[String, Vector2]:
	return {
		"start_position" : start_pos,
		"button_position" : button_pos,
	}

func get_button_pos() -> Vector2:
	return button_pos

func get_start_pos() -> Vector2:
	return start_pos

#region UI

func _grid_to_ui(pos: Vector2i) -> Vector2:
	return map_to_local(pos)

func _draw_ui() -> void:
	var tile_array: Array[Vector2i]
	
	clear()
	
	for tile in grid:
		if grid[tile] == TILES.Wall:
			tile_array.append(tile)
			set_cell(tile, 0, Vector2i(1, 1))
	

#endregion
