extends Control

@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var startup_player: AudioStreamPlayer = $StartupPlayer
@onready var turn_on_player: AudioStreamPlayer = $TurnOnPlayer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	_startup()

func _startup() -> void:
	turn_on_player.play(0.3)
	self.visible = true
	await get_tree().create_timer(0.1).timeout
	SoundManager.computer_hum_player.play()
	await get_tree().create_timer(0.1).timeout
	animation_player.play("open")
	await get_tree().create_timer(0.6).timeout
	startup_player.play()
	
