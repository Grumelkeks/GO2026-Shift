@tool
class_name SlidePuzzleFakeButton extends FakeButton

const size: float = 64.0

@onready var number_label: Label = %NumberLabel
@onready var button_region: Sprite2D = $ButtonRegion
@onready var texture_rect: TextureRect = $TextureRect

func set_number_label_text(text: String) -> void:
	number_label.text = text

func initialize_slide_button(number : int, _tile_pos : Vector2i, grid_size : Vector2i):
	set_number_label_text(str(number))

	var grid_width = grid_size[0]
	var grid_height = grid_size[1]
	var x = number % grid_width
	@warning_ignore("integer_division")
	var y = number / grid_width
	# Assert Button Texture is 128x128
	var region_width = 128.0 / grid_width
	var region_height = 128.0 / grid_height
	var region_offset_x = floor(x * region_width)
	var region_offset_y = floor(y * region_height)
	
	var tex : AtlasTexture = texture_rect.texture
	tex.region = Rect2(region_offset_x, region_offset_y, region_width, region_height)
