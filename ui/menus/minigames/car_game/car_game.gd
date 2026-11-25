class_name CarGame extends Node2D

@export var gear_to_speed: Dictionary[GearShifter.GEARS, float] = {
	GearShifter.GEARS.NEUTRAL: 0.0,
	GearShifter.GEARS.ONE: 10.0,
	GearShifter.GEARS.TWO: 20.0,
	GearShifter.GEARS.THREE: 80.0,
	GearShifter.GEARS.FOUR: 120.0,
	GearShifter.GEARS.FIVE: 140.0,
	GearShifter.GEARS.REVERSE: -10.0,
}

@export var target_length: float = 1000.0

@onready var path_2d: Path2D = %Path2D
@onready var path_follow_2d: PathFollow2D = %PathFollow2D

var acceleration: float = 120.0
var target_speed: float = 0.0:
	set(new_speed):
		target_speed = new_speed
var current_speed: float = 0.0
var current_gear: GearShifter.GEARS = GearShifter.GEARS.NEUTRAL:
	set(new_gear):
		current_gear = new_gear
		target_speed = gear_to_speed[current_gear]

func _process(delta: float) -> void:
	current_speed = move_toward(current_speed, target_speed, acceleration * delta)
	path_follow_2d.progress += current_speed * delta

func _ready() -> void:
	generate_track()

func generate_track() -> void:
	pass
