extends MazeTileMapLayer

func _generate_maze() -> void:
	var current_pos: Vector2i = Vector2i(button_pos_int.x - 1, button_pos_int.y + 2)
	var prev_positions: Array[Vector2i] = [current_pos]
	var prev_direction : Vector2i = Vector2i.DOWN
	grid[current_pos] = TILES.Floor
	while not prev_positions.is_empty():
		var neighbor_array: Array[Vector2i] = _valid_neighbors(current_pos)
		if neighbor_array:
			var biased_pos = _calculate_biased_element(current_pos, prev_direction)
			var next_pos = _biased_random_pick(neighbor_array, biased_pos)
			prev_direction = next_pos - current_pos
			current_pos = next_pos
			grid[current_pos] = TILES.Floor
			prev_positions.append(current_pos)
		else:
			if not prev_positions.is_empty():
				current_pos = prev_positions.pop_back()
			else:
				break

func _calculate_biased_element(current_pos : Vector2i, prev_direction : Vector2i):
	return current_pos + prev_direction

func _biased_random_pick(arr : Array[Vector2i], obj : Vector2i, bias : float = 0.6):
	if arr.has(obj):
		if randf_range(0, 1) < bias:
			return obj
	# else: pick random
	var direction = arr.pick_random()
	return direction
