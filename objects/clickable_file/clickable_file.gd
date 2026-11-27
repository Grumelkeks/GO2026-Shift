@tool
class_name ClickableFile extends ColorRect

@export var texture: Texture2D:
	set(new_texture):
		texture = new_texture
		set_texture(texture)
@export var text: String:
	set(new_text):
		text = new_text
		set_clickable_text(text)

@onready var texture_rect: TextureRect = %TextureRect
@onready var label: Label = %Label
@onready var fake_button: FakeButton = %FakeButton
@onready var collision_shape_2d: CollisionShape2D = %CollisionShape2D

var active: bool = false

func _ready() -> void:
	fake_button.entered.connect(on_fake_button_entered)
	fake_button.exited.connect(on_fake_button_exited)
	fake_button.pressed.connect(on_fake_button_pressed)
	resized.connect(_fit_collision)
	
	set_clickable_text(text)
	set_texture(texture)

func set_texture(new_texture: Texture2D) -> void:
	if not new_texture or not texture_rect:
		return
	texture_rect.texture = new_texture
	reset_size()

func set_clickable_text(new_text: String) -> void:
	if not new_text or not label:
		return
	label.text = new_text
	reset_size()

func _fit_collision() -> void:
	collision_shape_2d.shape.size = size
	collision_shape_2d.position = size/2

func activate() -> void:
	active = true

func on_fake_button_entered() -> void:
	SoundManager.play_clickable_label_hover_player()
	color.a = 0.4

func on_fake_button_exited() -> void:
	color.a = 0

func on_fake_button_pressed() -> void:
	if not active:
		return
	push_error("Not yet implemented")
