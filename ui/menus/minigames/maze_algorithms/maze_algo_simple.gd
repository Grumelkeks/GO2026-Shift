extends MazeTileMapLayer

func _generate_maze() -> void:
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
