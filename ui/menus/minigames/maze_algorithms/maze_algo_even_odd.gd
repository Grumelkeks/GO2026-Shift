extends MazeTileMapLayer

# A maze algorithm that only lets certain tiles expand into certain directions

func _generate_maze() -> void:
	var current_pos: Vector2i = Vector2i(button_pos_int.x - 1, button_pos_int.y + 2)
	if current_pos.y % 2 == 0:
		current_pos.y -= 1
	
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

func _valid_neighbors(pos: Vector2i) -> Array[Vector2i]:
	var neighbors: Array[Vector2i] = []
	
	var POSSIBLE_DIRECTIONS : Array[Vector2i] = []
	if pos.x % 2 == 0:
		POSSIBLE_DIRECTIONS.append_array([Vector2i.RIGHT, Vector2i.LEFT])
	if pos.y % 2 == 0:
		POSSIBLE_DIRECTIONS.append_array([Vector2i.UP, Vector2i.DOWN])
	if pos.x % 2 == 1 and pos.y % 2 == 1:
		POSSIBLE_DIRECTIONS = [Vector2i(-1, 0), Vector2i(0, 1), Vector2i(1, 0), Vector2i(0, -1)]
	
	for dir in POSSIBLE_DIRECTIONS:
		var neigbor: Vector2i = pos + dir
		if grid.has(neigbor) and grid[neigbor] == TILES.Wall and _valid_neighbor_neighbors(neigbor, dir):
				neighbors.append(neigbor)
	
	return neighbors
