extends Area2D

enum SHAPES {
	Square,
	Circle
}

@export var shape : SHAPES

@onready var shape_sprite_2d: Sprite2D = %ShapeSprite2D
@onready var collision_shape_2d: CollisionShape2D = %CollisionShape2D

var follow : bool = false

func _ready() -> void:
	input_event.connect(on_input_event)
	
	shape_sprite_2d.frame = shape

func _process(_delta: float) -> void:
	if follow:
		shape_sprite_2d.global_position = get_global_mouse_position()

func on_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
	if event.is_action_pressed("left_mouse"):
		follow = true
	if event.is_action_released("left_mouse"):
		follow = false
