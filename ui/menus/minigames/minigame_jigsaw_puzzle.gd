class_name MinigameJigsawPuzzle extends Minigame

@export_category("Internal")
@export var grid_size: Vector2i = Vector2i(3, 3)
@export var tile_size: Vector2 = Vector2(32.0, 32.0)

@export_category("UI")
@export var tile_distance: float = 2.0

@onready var nine_patch_rect: NinePatchRect = %NinePatchRect

const JIGSAW_PUZZLE_FAKE_BUTTON = preload("uid://df55dndwpy1n2")

func _ready() -> void:
	super()
	_init_jigsaw_puzzle()

func _set_difficulty(number : int) -> void:
	@warning_ignore("integer_division")
	var new_size: int = clamp(number/2, 3, 5)
	grid_size = Vector2i(new_size, new_size)

func _init_jigsaw_puzzle() -> void:
	for y in grid_size.x:
		for x in grid_size.y:
			var pos: Vector2i = Vector2i(x, y)
			var tile: JigsawPuzzleFakeButton = JIGSAW_PUZZLE_FAKE_BUTTON.instantiate()
			tile.move_done.connect(on_tile_move_done.bind(tile))
			tile.goal_pos = pos
			tile.position = pos * tile_size.x
			nine_patch_rect.add_child(tile)

func on_tile_move_done(pos: Vector2, tile: JigsawPuzzleFakeButton) -> void:
	print(tile, pos)
