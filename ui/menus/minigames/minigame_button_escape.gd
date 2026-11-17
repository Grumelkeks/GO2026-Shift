extends Minigame

## Number of times the button tries to escape
@export_category("Button Escape")
@export var button_escapes : int = 4
@export var max_button_escapes : int = 12
@export var button_escape_distance : int = 256
@export var bounds: Rect2 = Rect2(Vector2(64, 48), Vector2(508, 216))

@export var tween_duration : float = 0.2

@onready var yes_button: FakeButton = %YesButton
@onready var no_button: FakeButton = %NoButton
@onready var fake_mouse_detection_area: FakeMouseDetectionArea = %FakeMouseDetectionArea

var current_button_escapes : int = 0
var tween : Tween

func _ready() -> void:
	super()
	yes_button.pressed.connect(func(): _lost())
	no_button.pressed.connect(func(): _won())
	fake_mouse_detection_area.entered.connect(on_fake_mouse_detection_area_entered)

func on_fake_mouse_detection_area_entered() -> void:
	if current_button_escapes < button_escapes:
		SoundManager.whoosh_player.play()
		current_button_escapes += 1
		var target_pos : Vector2 = Vector2.ZERO
		while not bounds.has_point(target_pos):
			var target_dir : Vector2 = Vector2.RIGHT.rotated(randf_range(0, 2*PI))
			var target_vector : Vector2 = target_dir * button_escape_distance
			target_pos = no_button.position + target_vector
		_reset_tween()
		tween.tween_property(no_button, "position", target_pos, tween_duration)

func _set_difficulty(number : int) -> void:
	button_escapes += clamp(floor(float(number)/4), 0, max_button_escapes)

func _reset_tween() -> void:
	if tween:
		tween.kill()
	
	tween = create_tween().set_ease(Tween.EASE_IN_OUT).set_trans(Tween.TRANS_QUAD)
