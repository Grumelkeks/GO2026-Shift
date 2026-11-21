class_name Credits extends Control

@onready var animation_player: AnimationPlayer = $AnimationPlayer

func roll_credits():
	animation_player.play("roll_credits")

func stop():
	animation_player.stop()

func pause():
	animation_player.pause()

func animation_playing() -> bool:
	return animation_player.is_playing()

func get_animation_time() -> float:
	if not animation_player.current_animation:
		return 0.0
	return (animation_player.current_animation_position / animation_player.current_animation_length)
