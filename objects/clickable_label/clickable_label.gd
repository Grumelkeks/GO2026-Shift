class_name ClickableLabel extends Label

signal start_game(name: String)

@onready var fake_button: FakeButton = %FakeButton
@onready var collision_shape_2d: CollisionShape2D = %CollisionShape2D

var active: bool = false

func _ready() -> void:
	fake_button.entered.connect(on_fake_button_entered)
	fake_button.exited.connect(on_fake_button_exited)
	fake_button.pressed.connect(on_fake_button_pressed)
	resized.connect(_fit_collision)

func set_clickable_text(new_text: String) -> void:
	text = new_text
	reset_size()

func _fit_collision() -> void:
	collision_shape_2d.shape.size = size
	collision_shape_2d.position = size/2

func activate() -> void:
	active = true

func on_fake_button_entered() -> void:
	SoundManager.play_clickable_label_hover_player()
	var tween: Tween = create_tween().set_parallel().set_ease(Tween.EASE_IN_OUT).set_trans(Tween.TRANS_CUBIC)
	tween.tween_property(self, "offset_transform_scale", Vector2(1.05, 1.05), 0.2)
	tween.tween_property(self, "offset_transform_rotation", PI/64 * [-1, 1].pick_random(), 0.2)

func on_fake_button_exited() -> void:
	var tween: Tween = create_tween().parallel().set_ease(Tween.EASE_IN_OUT).set_trans(Tween.TRANS_CUBIC)
	tween.tween_property(self, "offset_transform_scale", Vector2(1, 1), 0.2)
	tween.tween_property(self, "offset_transform_rotation", 0.0, 0.1)

func on_fake_button_pressed() -> void:
	if not active:
		return
	
	start_game.emit(text)
