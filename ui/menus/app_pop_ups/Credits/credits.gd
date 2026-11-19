extends Control

@onready var animation_player: AnimationPlayer = $AnimationPlayer

func roll_credits():
	animation_player.play("roll_credits")

func stop():
	animation_player.stop()

func pause():
	animation_player.pause()
