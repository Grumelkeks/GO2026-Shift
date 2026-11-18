@tool
extends FakeButton
class_name ShiftingCup

@onready var label: Label = $Label

@export var yes_texture: Texture2D
@export var no_texture: Texture2D

@onready var animation_player: AnimationPlayer = $AnimationPlayer

func set_state(win : bool):
	match win:
		true:
			label.text = "No"
			button_sprite_2d.texture = no_texture
		false:
			label.text = "Yes"
			button_sprite_2d.texture = yes_texture

func lower_cup() -> void:
	animation_player.play_backwards("lift_cup")

func lift_cup() -> void:
	animation_player.play("lift_cup")
	await animation_player.animation_finished
	return
