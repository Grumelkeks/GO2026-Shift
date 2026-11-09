class_name EffectCamera2D extends Camera2D

@export_category("Mouse Follow")
@export var follow_sensitivity : float = 0.02;
@export var follow_speed : float = 120;

@export_category("Camera Shake")
@export var std_period : float = 0.1
@export var std_magnitude : float = 2.0

var target_pos : Vector2 = Vector2.ZERO

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	anchor_mode = Camera2D.ANCHOR_MODE_FIXED_TOP_LEFT

func _input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		target_pos = MouseManager.fake_cursor.get_pos() * follow_sensitivity
	if event.is_action_pressed("ui_accept"):
		camera_shake()

func _process(delta: float) -> void:
	offset.x = move_toward(offset.x, target_pos.x, follow_speed * delta);
	offset.y = move_toward(offset.y, target_pos.y, follow_speed * delta);

func camera_shake(magnitude : float = std_magnitude, period : float = std_period) -> void:
	var initial_transform:Transform2D = self.transform
	var elapsed_time:float = 0.0
	while elapsed_time < period:
		var shake_offset = Vector2(
		randf_range(-magnitude, magnitude),
		randf_range(-magnitude, magnitude)
		)
		self.transform.origin = initial_transform.origin + shake_offset
		elapsed_time += get_process_delta_time()
		await get_tree().process_frame
	self.transform = initial_transform
