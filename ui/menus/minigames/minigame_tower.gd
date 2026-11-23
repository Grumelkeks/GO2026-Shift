class_name MinigameTower extends Minigame

enum DIRS{
	Left,
	Right,
}

@export var stack_count_to_finish: int = 3
@export var start_size: float = 256

@onready var v_box_container: VBoxContainer = %VBoxContainer

@onready var start_tower_tile: ClickableTowerTile = %StartTowerTile

const TOWER_TILE = preload("uid://jbqsw1wdcx52")
const CLICKABLE_TOWER_TILE = preload("uid://b78lxjak2csq7")

var current_tile: NinePatchRect
var current_middle: float = 0.0
var current_size: float = start_size
var current_count: int = 0
var done: bool = false

var is_placing: bool = false

var tween: Tween

func _ready() -> void:
	super()
	clear_tower_tiles()
	spawn_tower_tile()
	
	start_tower_tile.pressed.connect(_lost)

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("left_mouse"):
		place_tower_tile()

func _set_difficulty(number : int) -> void:
	stack_count_to_finish = clamp(number * 2, 4, 20)

func clear_tower_tiles() -> void:
	for child in v_box_container.get_children():
		if child.name == "StartTowerTile":
			continue
		child.queue_free()

func spawn_tower_tile() -> void:
	if current_count >= stack_count_to_finish:
		done = true
		current_tile = CLICKABLE_TOWER_TILE.instantiate() as ClickableTowerTile
		current_tile.deactivate()
		current_tile.pressed.connect(_won)
	else:
		current_tile = TOWER_TILE.instantiate()
	current_count += 1
	current_tile.custom_minimum_size.x = current_size
	v_box_container.add_child(current_tile)
	v_box_container.move_child(current_tile, 0)
	if done:
		current_tile.set_text("No")
	animate_tower()

func animate_tower() -> void:
	move_tower_tile(DIRS.Right)

func move_tower_tile(dir: DIRS) -> void:
	match dir:
		DIRS.Right:
			_reset_tween()
			tween.finished.connect(move_done.bind(DIRS.Left))
			tween.tween_property(current_tile, "offset_transform_position:x", start_size, 2.0)
			
		DIRS.Left:
			_reset_tween()
			tween.finished.connect(move_done.bind(DIRS.Right))
			tween.tween_property(current_tile, "offset_transform_position:x", -start_size, 2.0)

func move_done(dir: DIRS) -> void:
	move_tower_tile(dir)

func _reset_tween() -> void:
	if tween:
		tween.kill()
	tween = create_tween().set_ease(Tween.EASE_IN_OUT).set_trans(Tween.TRANS_CUBIC)

func on_done() -> void:
	current_tile.active = true

func place_tower_tile() -> void:
	if is_placing:
		return
	is_placing = true
	tween.stop()

	var offset: float = current_tile.offset_transform_position.x - current_middle
	var new_size: float = current_size - abs(offset)
	var new_middle: float = current_middle + offset / 2.0

	current_size = new_size
	current_middle = new_middle

	_reset_tween()
	tween.tween_property(current_tile, "custom_minimum_size:x", current_size, 0.5)
	tween.parallel().tween_property(current_tile, "offset_transform_position:x", current_middle, 0.5)
	await tween.finished
	
	if new_size <= 0.0:
		_lost()
		return
	
	if done:
		on_done()
		return
	
	is_placing = false
	spawn_tower_tile()
