extends Minigame

@onready var yes_button: Button = %YesButton
@onready var no_button: Button = %NoButton

func _ready() -> void:
	super()
	yes_button.pressed.connect(func(): lost.emit())
	no_button.pressed.connect(func(): won.emit())
