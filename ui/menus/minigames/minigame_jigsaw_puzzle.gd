class_name MinigameJigsawPuzzle extends Minigame

@export_category("Internal")
@export var grid_size: Vector2i = Vector2i(2, 2)
@export var tile_size: Vector2 = Vector2(64.0, 64.0)
@export var allowed_error: float = 16.0

@export_category("UI")
@export var texture: Texture
@export var texture_size: Vector2 = Vector2(240.0, 240.0)
@export var nine_patch_edge_width: Vector2 = Vector2(2.0, 2.0)
@export var free_space: Rect2 = Rect2(64, 32, 508, 244)

@onready var nine_patch_rect: NinePatchRect = %NinePatchRect
@onready var yes_button: FakeButton = %YesButton
@onready var big_no_button: FakeButton = %BigNoButton

const JIGSAW_PUZZLE_FAKE_BUTTON = preload("uid://df55dndwpy1n2")

var correct_tile_pos: Dictionary[JigsawPuzzleFakeButton, Vector2i]

func _ready() -> void:
	super()
	init_jigsaw_puzzle()
	hide_big_button()
	yes_button.pressed.connect(func(): _lost())
	big_no_button.pressed.connect(func(): _won())

func _set_difficulty(number : int) -> void:
	@warning_ignore("integer_division")
	var new_size: int = clamp(number/2, 2, 5)
	grid_size = Vector2i(new_size, new_size)

func clear() -> void:
	for child in nine_patch_rect.get_children():
		child.queue_free()

func init_jigsaw_puzzle() -> void:
	clear()
	await init_nine_patch_rect()
	for y in grid_size.x:
		for x in grid_size.y:
			var pos: Vector2i = Vector2i(x, y)
			var tile: JigsawPuzzleFakeButton = JIGSAW_PUZZLE_FAKE_BUTTON.instantiate()
			tile.move_done.connect(on_tile_move_done.bind(tile))
			tile.position = _grid_to_ui(pos)
			correct_tile_pos[tile] = _grid_to_ui(pos)
			nine_patch_rect.add_child(tile)
			set_up_texture(tile, pos)
	spread_tiles()

func init_nine_patch_rect() -> void:
	nine_patch_rect.custom_minimum_size = (Vector2(grid_size) * tile_size) + (2 * nine_patch_edge_width)
	await nine_patch_rect.resized

func set_up_texture(tile: JigsawPuzzleFakeButton, pos: Vector2) -> void:
	var rect_size: Vector2 = Vector2(texture_size.x / grid_size.x, texture_size.y / grid_size.y)
	var rect: Rect2 = Rect2(pos * rect_size, rect_size)
	var new_atlas: AtlasTexture = AtlasTexture.new()
	new_atlas.atlas = texture
	new_atlas.region = rect
	tile.texture_rect.texture = new_atlas

func check_tile_in_correct_pos(tile: JigsawPuzzleFakeButton, pos: Vector2) -> void:
	if correct_tile_pos[tile].distance_to(pos) <= allowed_error:
		tile.set_pos(correct_tile_pos[tile], 0.1)
		correct_tile_pos.erase(tile)
	if correct_tile_pos.is_empty():
		show_big_button()

func _move_button_to_rect():
	var top_left_pos = nine_patch_rect.global_position
	var rect_size = nine_patch_rect.size
	var middle_pos = (2 * top_left_pos + rect_size) / 2

	var width : float = grid_size.x * 32 + 4
	var button_scale : float = width / 64.0
	
	big_no_button.global_position = middle_pos
	big_no_button.scale = Vector2(button_scale, button_scale)

func hide_big_button():
	big_no_button.modulate = Color(1.0, 1.0, 1.0, 0.0)
	big_no_button.monitoring = false

func show_big_button():
	_move_button_to_rect()
	var tween = get_tree().create_tween()
	tween.tween_property(big_no_button, "modulate", Color(1.0, 1.0, 1.0, 1.0), 0.2)
	big_no_button.monitoring = true

func on_tile_move_done(pos: Vector2, tile: JigsawPuzzleFakeButton) -> void:
	check_tile_in_correct_pos(tile, pos)

func _grid_to_ui(pos: Vector2i) -> Vector2:
	return (Vector2(pos) * tile_size) + tile_size/2 + nine_patch_edge_width

func spread_tiles() -> void:
	print(nine_patch_rect.position)
	for tile: JigsawPuzzleFakeButton in correct_tile_pos.keys():
		var rand_pos: Vector2 = Vector2(randf_range(free_space.position.x, free_space.size.x), randf_range(free_space.position.y, free_space.size.y)) - nine_patch_rect.position
		tile.set_pos(rand_pos)
