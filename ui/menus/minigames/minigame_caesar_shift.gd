class_name CaesarShiftMinigame extends Minigame

@export_category("Caesar Shift")
@export var shift_key: int = 5
@export var alphabet_length: int = 26

@export_category("Buttons")
@export var bounds: Rect2 = Rect2(64, 64, 508, 164)
@export var buttons_from_middle_distance: float = 128
@export var no_to_yes_distance: float = 64

@onready var alphabet_label: Label = %AlphabetLabel
@onready var alphabet_encrypted_label: Label = %AlphabetEncryptedLabel

@onready var no_fake_button: FakeButton = %NoFakeButton
@onready var yes_fake_button: FakeButton = %YesFakeButton
@onready var no_label: Label = %NoLabel
@onready var yes_label: Label = %YesLabel

func _ready() -> void:
	super()
	no_fake_button.pressed.connect(func(): _won())
	yes_fake_button.pressed.connect(func(): _lost())
	
	shift_key = randi_range(1, 25)
	init_alphabet(alphabet_length)
	init_label()
	move_buttons()

func _set_difficulty(number : int) -> void:
	alphabet_length -= clamp((number * 4), 1, 26)

func init_alphabet(length: int) -> void:
	alphabet_label.text = get_alphabet_string(length)
	alphabet_encrypted_label.text = encrypt_text(get_alphabet_string(length))

func init_label() -> void:
	no_label.text = encrypt_text(no_label.text)
	yes_label.text = encrypt_text(yes_label.text)

func move_buttons() -> void:
	no_fake_button.position = get_random_button_pos(buttons_from_middle_distance)
	yes_fake_button.position = get_random_button_pos(no_to_yes_distance)

func get_random_button_pos(distance: float) -> Vector2:
	var target_pos : Vector2 = Vector2.ZERO
	while not bounds.has_point(target_pos):
		var target_dir : Vector2 = Vector2.RIGHT.rotated(randf_range(0, 2*PI))
		var target_vector : Vector2 = target_dir * distance
		target_pos = bounds.get_center() + target_vector
	return target_pos

func encrypt_text(text: String, key: int = shift_key) -> String:
	var encrypted_text: String = ""
	
	for c in text:
		encrypted_text += shift_char(c, key)
	
	return encrypted_text

func shift_char(c: String, key: int) -> String:
	var code = c.unicode_at(0)
	if code >= "A".unicode_at(0) and code <= "Z".unicode_at(0):
		return char((code - "A".unicode_at(0) + key) % 26 + "A".unicode_at(0))
	if code >= "a".unicode_at(0) and code <= "z".unicode_at(0):
		return char((code - "a".unicode_at(0) + key) % 26 + "a".unicode_at(0))
	return c 

func get_alphabet_string(length: int = 26) -> String:
	length = clamp(length, 1, 26)
	var alphabet: String = " | "
	for i in range(length):
		alphabet += char(i + "A".unicode_at(0)) + " | "
	return alphabet
