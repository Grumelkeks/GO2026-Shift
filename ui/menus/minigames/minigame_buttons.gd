extends Minigame

@onready var yes_button: FakeButton = %YesButton
@onready var no_button: FakeButton = %NoButton

func _ready() -> void:
	super()
	yes_button.pressed.connect(func(): _lost())
	no_button.pressed.connect(func(): _won())

func _set_difficulty(_number : int) -> void:
	pass
