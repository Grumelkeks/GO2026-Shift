extends Control

@onready var animation_player: AnimationPlayer = $AnimationPlayer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	_startup()

func _startup() -> void:
	SoundManager.play_turn_on(0.3)
	self.visible = true
	await get_tree().create_timer(0.1).timeout
	SoundManager.play_computer_hum()
	await get_tree().create_timer(0.1).timeout
	animation_player.play("open")
	await get_tree().create_timer(0.6).timeout
	SoundManager.play_startup()
	
