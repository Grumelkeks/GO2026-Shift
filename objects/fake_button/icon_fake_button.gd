@tool
class_name IconFakeButton extends FakeButton

@export var icon_texture: Texture2D:
	set(new_texture):
		icon_texture = new_texture
		if Engine.is_editor_hint() and button_sprite_2d:
			button_sprite_2d.texture = icon_texture

@onready var icon_sprite_2d: Sprite2D = %IconSprite2D

func _ready() -> void:
	super()
	icon_sprite_2d.texture = icon_texture
