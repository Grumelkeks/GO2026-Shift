class_name FakeCursor extends CharacterBody2D

@export var sensitivity : float = 1.0

@onready var big_collision_shape_2d: CollisionShape2D = %BigCollisionShape2D

var enabled: bool = true
var motion: Vector2 = Vector2.ZERO

func _ready() -> void:
	disable()
	disable_big_shape()

func _input(event: InputEvent) -> void:
	if not enabled:
		return
	if event is InputEventMouseMotion:
		motion += event.relative * sensitivity

func get_pos() -> Vector2:
	return global_position

func set_pos(pos: Vector2) -> void:
	global_position = pos
	motion = Vector2.ZERO

func _physics_process(delta: float) -> void:
	if not enabled:
		return
	velocity = motion / delta
	motion = Vector2.ZERO
	move_and_slide()

func enable() -> void:
	enabled = true
	visible = true

func disable() -> void:
	enabled = false
	visible = false

func enable_big_shape() -> void:
	big_collision_shape_2d.disabled = false

func disable_big_shape() -> void:
	big_collision_shape_2d.disabled = true
