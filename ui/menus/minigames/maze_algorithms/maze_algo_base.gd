@abstract
extends TileMapLayer
class_name MazeTileMapLayer 

enum TILES {
	Floor = 0,
	Wall = 1
}

@export var field_size: Vector2i = Vector2i(31, 15)
@export var button_field_size: Vector2i = Vector2i(6, 3)
@export var button_field_position_variation: Vector2i = Vector2i(3, 2)

@export var DIRECTIONS: Array[Vector2i] = [Vector2i(-1, 0), Vector2i(0, 1), Vector2i(1, 0), Vector2i(0, -1)]
@export var DIRECTIONS_CHECK: Array[Vector2i] = [
	Vector2i(-1, -1), Vector2i(0, -1), Vector2i(1, -1),
	Vector2i(-1, 0), 					Vector2i(1, 0),
	Vector2i(-1, 1), Vector2i(0, 1), Vector2i(1, 1),
]

var button_pos_int : Vector2i = Vector2i.ZERO
var start_pos : Vector2 = Vector2.ZERO
var button_pos : Vector2 = Vector2.ZERO

var grid: Dictionary[Vector2i, TILES] = {}

func generate() -> void:
	_init_grid()
	_generate_button_area()
	_generate_maze()
	_generate_opening()
	_draw_ui()

func set_difficulty(number : int) -> void:
	var extra_size_x = clamp(floor(float(number)/4), 0, 3) * 2
	var extra_size_y = clamp(floor(float(number)/6), 0, 1) * 2
	# Max Size without needing to resize the PopUp is 37x17
	field_size += Vector2i(extra_size_x, extra_size_y)

func _init_grid() -> void:
	for y in field_size.y:
		var pos: Vector2i
		for x in field_size.x:
			pos = Vector2i(x, y)
			grid[pos] = TILES.Wall

func _generate_button_area() -> void:
	var rand_button_pos: Vector2i = Vector2i(randi_range(-button_field_position_variation.x, button_field_position_variation.x), randi_range(-button_field_position_variation.y, button_field_position_variation.y))
	@warning_ignore("integer_division")
	rand_button_pos += (field_size/2) - (button_field_size/2)
	push_warning("Setting to - 2 gets rid of 1 block walls right adds 1 left but it seems like that's much better")
	rand_button_pos.x += rand_button_pos.x % 2 - 2 # makes sure the maze walls are placed \
	rand_button_pos.y += rand_button_pos.y % 2 - 1 # where walls usually are (odd columns/rows)
	button_pos_int = rand_button_pos
	for y in button_field_size.y:
		for x in button_field_size.x:
			var pos: Vector2i = Vector2i(x, y) + rand_button_pos
			grid[pos] = TILES.Floor
	
	button_pos = (_grid_to_ui(button_pos_int - Vector2i(1, 1)) + \
			  _grid_to_ui(button_pos_int + button_field_size)) / 2.0

@abstract
func _generate_maze() -> void

func _generate_opening():
	var valid_edge_tiles: Array[Vector2i] = []
	
	for y in field_size.y:
		for x in field_size.x:
			var pos : Vector2i = Vector2i(x, y)
			if grid.has(pos):
				pass
			if (x == 0 or x == field_size.x - 1) or (y == 0 or y == field_size.y - 1):
				# pos is an edge tile position
				for dir in DIRECTIONS:
					var neighbor: Vector2i = pos + dir
					if grid.has(neighbor) and grid[neighbor] == TILES.Floor:
						valid_edge_tiles.append(pos)
		
	var rand_tile = valid_edge_tiles.pick_random()
	grid[rand_tile] = TILES.Floor
	start_pos = _grid_to_ui(rand_tile)

func _valid_neighbors(pos: Vector2i) -> Array[Vector2i]:
	var neighbors: Array[Vector2i] = []
	
	for dir in DIRECTIONS:
		var neigbor: Vector2i = pos + dir
		if grid.has(neigbor) and grid[neigbor] == TILES.Wall and _valid_neighbor_neighbors(neigbor, dir):
				neighbors.append(neigbor)
	
	return neighbors

func _valid_neighbor_neighbors(pos: Vector2i, dir: Vector2i = Vector2i(1, 1)) -> bool:
	var count: int = 0
	
	for dir_check in DIRECTIONS_CHECK:
		if (dir.y == 0 and dir.x == -dir_check.x) or (dir.x == 0 and dir.y == -dir_check.y):
			continue
		var neigbor: Vector2i = pos + dir_check
		if grid.has(neigbor) and grid[neigbor] == TILES.Wall:
				count += 1
	
	return (count >= 5)

func print_maze() -> void:
	for y in field_size.y:
		var row: Array[TILES] = []
		for x in field_size.x:
			var pos: Vector2i = Vector2i(x, y)
			row.append(grid.get(pos))
		print(row)

func get_extents() -> Dictionary[String, Vector2]:
	var top : int = 0
	var left : int = 0
	var right : int = field_size.x - 1
	var bottom : int = field_size.y - 1
	return {
		"top_left" : map_to_local(Vector2i(left, top)),
		"top_right" : map_to_local(Vector2i(right, top)),
		"bottom_left" : map_to_local(Vector2i(left, bottom)),
		"bottom_right" : map_to_local(Vector2i(right, bottom)),
	}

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
			#set_cell(tile, 0, Vector2i(1, 1))
	
	set_cells_terrain_connect(tile_array, 0, 0)
	

#endregion
