extends TextureRect
class_name TerminalBG

@onready var sprite_2d: Sprite2D = $Sprite2D
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var center_container: CenterContainer = $CenterContainer


func _ready() -> void:
	toggle_visibility(false)

func toggle_visibility(on : bool) -> void:
	sprite_2d.visible = on
	center_container.visible = on

func start_loading():
	toggle_visibility(true)
	animation_player.play("load")

func stop_loading():
	toggle_visibility(false)
	animation_player.stop()
