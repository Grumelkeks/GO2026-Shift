@tool
class_name IconFakeButton extends FakeButton

enum STATE {
	Idle,
	Hovered
}

@export var app_resource: AppResource:
	set(new_resource):
		app_resource = new_resource
		if Engine.is_editor_hint():
			_set_app_config()

@onready var app_texture: Sprite2D = %AppTexture
@onready var color_rect: ColorRect = $ColorRect
@onready var label: Label = %Label

var state = STATE.Idle
var time_hovered = 0

var locked: bool = false

func _ready() -> void:
	super()
	_set_app_config()

func _set_app_config() -> void:
	if app_texture:
		app_texture.texture = app_resource.texture
		app_texture.hframes = app_resource.frames + 1 # plus one for the idle texture
	if label:
		label.text = app_resource.app_name

func _process(delta: float) -> void:
	match state:
		STATE.Idle:
			_stop_animation(delta)
		STATE.Hovered:
			_animate(delta)

func activate(delay: float = 2.5) -> void:
	var tween: Tween = create_tween().set_ease(Tween.EASE_IN_OUT).set_trans(Tween.TRANS_CUBIC)
	tween.tween_property(self, "scale", Vector2(2.0, 2.0), 0.5).set_delay(delay)
	await tween.finished
	if not locked:
		monitoring = true

func deactivate() -> void:
	monitoring = false
	var tween: Tween = create_tween().set_ease(Tween.EASE_IN_OUT).set_trans(Tween.TRANS_CUBIC)
	tween.tween_property(self, "scale", Vector2(0.0, 0.0), 0.5)
	await tween.finished

func lock() -> void:
	locked = true
	monitoring = false
	if app_texture.material:
		var tween := create_tween()
		tween.tween_method(
			func(value: float): app_texture.material.set_shader_parameter("amount", value),
			0.0,
			1.0,
			0.5
		)

func unlock() -> void:
	locked = false
	if app_texture.material:
		var tween := create_tween()
		tween.tween_method(
			func(value: float): app_texture.material.set_shader_parameter("amount", value),
			1.0,
			0.0,
			0.5
		).set_delay(2.5)
	monitoring = true

func _stop_animation(_delta) -> void:
	_toggle_color_rect(false)
	time_hovered = 0
	app_texture.frame = 0

func _animate(delta) -> void:
	time_hovered += delta
	_toggle_color_rect(true)
	var frame
	var frame_time = app_resource.animation_time / app_resource.frames
	if app_resource.looping:
		frame = floor(int(time_hovered / frame_time)) % app_resource.frames + 1
	else :
		frame = clamp(floor(int(time_hovered / frame_time) + 1), 1, app_resource.frames)
	app_texture.frame = frame

func _toggle_color_rect(on : bool) -> void:
	if color_rect:
		color_rect.visible = on

func set_mouse_state(new_state: MOUSE_STATES) -> void:
	mouse_state = new_state
	
	match mouse_state:
		MOUSE_STATES.Normal:
			state = STATE.Idle
		MOUSE_STATES.Hovered:
			state = STATE.Hovered
