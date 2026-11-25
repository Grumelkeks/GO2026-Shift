class_name GearShifter extends Node2D

enum GEARS {
	ONE = 1, THREE = 3, FIVE = 5,
	TWO = 2, FOUR = 4, REVERSE = 6,
	NEUTRAL = 7,
}

signal shift_gear(gear: GEARS)

@export var gear_grid : Dictionary[Vector2i, GEARS] = {
	Vector2i(-1,-1): GEARS.ONE, 	Vector2i(0,-1): GEARS.THREE, Vector2i(1,-1): GEARS.FIVE, 
								Vector2i(0, 0): GEARS.NEUTRAL,
	Vector2i(-1,1): GEARS.TWO, 	Vector2(0,1): GEARS.FOUR, 	Vector2(1,1): GEARS.REVERSE,
	
}

@export var connections : Dictionary[Vector2i, Vector2i] = {
	Vector2(-1, -1): Vector2(-1, 0), Vector2(0, -1): Vector2(0, 0), Vector2(1,-1): Vector2(1, 0),
	Vector2(-1, 0): Vector2(0, 0), Vector2(0, 0): Vector2(1, 0), #Neutral row
	Vector2(-1, 1): Vector2(-1, 0), Vector2(0, 1): Vector2(0, 0), Vector2(1,1): Vector2(1, 0),
}

@export var grid_to_ui_multi: Vector2 = Vector2(25.0, 16.0)
@export var max_allowed_error: float = 8.0

@onready var gearstick_fake_button: GearstickFakeButton = %GearstickFakeButton
@onready var shift_sprite: Sprite2D = %ShiftSprite

var shift_held: bool = false:
	set(new_value):
		shift_held = new_value
		gearstick_fake_button.active = shift_held
		if shift_held:
			shift_sprite.frame = 1
		if not shift_held:
			shift_sprite.frame = 0
			current_gear = get_new_gear(gearstick_fake_button.position)

var current_gear: GEARS = GEARS.NEUTRAL:
	set = set_current_gear

var tween: Tween

var goal_pos: Vector2

func _ready() -> void:
	gearstick_fake_button.released.connect(on_gearstick_released)
	gearstick_fake_button.movement_position.connect(on_movement_position)
	gearstick_fake_button.active = false
	
	print_gear_shifter()

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("shift"):
		shift_held = true
	if event.is_action_released("shift"):
		shift_held = false

func on_gearstick_released() -> void:
	if gearstick_fake_button.position.y <= 0 + max_allowed_error and gearstick_fake_button.position.y >= 0 - max_allowed_error:
		gearstick_fake_button.set_pos(Vector2(0.0, 0.0), 0.02)

func on_movement_position(pos: Vector2) -> void:
	pos = to_local(pos)
	pos.x = clamp(pos.x, grid_to_ui(gear_grid.find_key(GEARS.ONE)).x, grid_to_ui(gear_grid.find_key(GEARS.REVERSE)).x)
	pos.y = clamp(pos.y, grid_to_ui(gear_grid.find_key(GEARS.ONE)).y, grid_to_ui(gear_grid.find_key(GEARS.REVERSE)).y)
	if abs(pos.y) > max_allowed_error:
		for notch: int in [-1, 0, 1]:
			var notch_vector: Vector2 = grid_to_ui(Vector2i(notch, sign(pos.y)))
			if check_close_notch(gearstick_fake_button.position, notch_vector):
				gearstick_fake_button.set_pos(Vector2(notch_vector.x, notch_vector.y), 0.02)
	else:
		gearstick_fake_button.set_pos(Vector2(pos.x, 0.0))

func check_close_notch(pos: Vector2, notch_pos: Vector2) -> bool:
	if pos.x <= notch_pos.x + max_allowed_error and pos.x >= notch_pos.x - max_allowed_error:
		return true
	return false

func get_new_gear(pos: Vector2) -> GEARS:
	var grid_pos: Vector2i = ui_to_grid(pos)
	return gear_grid.get_or_add(grid_pos, GEARS.NEUTRAL)

func set_current_gear(new_gear: GEARS) -> void:
	current_gear = new_gear
	shift_gear.emit(current_gear)

func print_gear_shifter() -> void:
	for y in range(-1, 2):
		var row: String = ""
		var second_row: String = ""
		for x in range(-1, 2):
			var pos : Vector2i = Vector2i(x, y)
			if gear_grid.get(pos):
				if gear_grid.get(pos) == current_gear:
					row += "* "
				else:
					row += str(gear_grid.get(pos)) + " "
			if y == 0:
				if connections.has(pos):
					row += "- "
			if connections.has(pos):
				second_row += "| "
		if y == 1:
			print(second_row)
		print(row)
		if y == -1:
			print(second_row)

func grid_to_ui(pos: Vector2i) -> Vector2:
	return Vector2(pos.x * grid_to_ui_multi.x, pos.y * grid_to_ui_multi.y)

func ui_to_grid(pos: Vector2) -> Vector2i:
	@warning_ignore("integer_division")
	return Vector2i(pos.x / grid_to_ui_multi.x, pos.y / grid_to_ui_multi.y)

func init_ui_grid() -> void:
	pass
