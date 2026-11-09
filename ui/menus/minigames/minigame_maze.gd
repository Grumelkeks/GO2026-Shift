extends Minigame

@export var field_size: Vector2i = Vector2i(35, 15)
@export var button_field_size: Vector2i = Vector2i(8, 6)

@onready var no_button: FakeButton = %NoButton
@onready var tile_map_layer: TileMapLayer = %TileMapLayer
@onready var fake_cursor_spawn_marker: FakeCursorSpawnMarker = %FakeCursorSpawnMarker

const DIRS := [Vector2i.RIGHT, Vector2i.DOWN, Vector2i.LEFT, Vector2i.UP]

func _ready() -> void:
	super()
	no_button.pressed.connect(func(): won.emit())
	
	var info : Dictionary[String, Vector2] = generate()
	no_button.position = info.get("button")
	fake_cursor_spawn_marker.set_pos(info.get("start"))

func generate() -> Dictionary[String, Vector2]:
	var tile_array : Array[Vector2i] = []
	tile_array.append_array(draw_walls(field_size))
	
	var rand_start_pos : Vector2i = tile_array.pick_random()
	while rand_start_pos in [Vector2i(0, 0), Vector2i(field_size.x - 1, 0), Vector2i(0, field_size.y - 1), Vector2i(field_size.x - 1, field_size.y - 1)]:
		rand_start_pos = tile_array.pick_random()
	
	var rand_button_pos : Vector2i = Vector2i(randi_range(2, field_size.x - button_field_size.x - 2), randi_range(2, field_size.y  - button_field_size.y - 2))
	tile_array.append_array(draw_walls(button_field_size, rand_button_pos ))
	
	tile_array.erase(rand_start_pos)
	
	tile_map_layer.set_cells_terrain_connect(tile_array, 0, 0)
	
	var start_pos : Vector2 = (Vector2(rand_start_pos) + Vector2(0.5, 0.5)) * tile_map_layer.tile_set.tile_size.x + tile_map_layer.position
	var button_pos : Vector2 = (Vector2(rand_button_pos) + Vector2(button_field_size)/2.0) * tile_map_layer.tile_set.tile_size.x + tile_map_layer.position
	
	print(rand_start_pos * 16.0 + tile_map_layer.position)
	print(start_pos)
	
	return {
		"start": rand_start_pos * 16.0,
		"button": button_pos
	}

func draw_walls(room: Vector2i, offset: Vector2i = Vector2i.ZERO) -> Array[Vector2i]:
	var tile_array : Array[Vector2i] = []
	for x in room.x:
		for y in room.y:
			if x == 0 or x == room.x - 1:
				tile_array.append(Vector2i(x, y) + offset)
			elif y == 0 or y == room.y - 1:
				tile_array.append(Vector2i(x, y) + offset)
	return tile_array
