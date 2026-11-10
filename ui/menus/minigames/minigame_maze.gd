extends Minigame

@onready var no_button: FakeButton = %NoButton
@onready var fake_cursor_spawn_marker: FakeCursorSpawnMarker = %FakeCursorSpawnMarker
@onready var maze_tile_map_layer: MazeTileMapLayer = %MazeTileMapLayer

func _ready() -> void:
	super()
	no_button.pressed.connect(func(): won.emit())
	var maze_info = maze_tile_map_layer.generate()
	no_button.global_position = maze_info[MazeTileMapLayer.INFO.ButtonPos]
	fake_cursor_spawn_marker.set_pos(maze_info[MazeTileMapLayer.INFO.StartPos])
