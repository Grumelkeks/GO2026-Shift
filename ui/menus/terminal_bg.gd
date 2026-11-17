extends TextureRect
class_name TerminalBG

@onready var sprite_2d: Sprite2D = $Sprite2D
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var center_container: CenterContainer = $CenterContainer
@onready var hacking_label: Label = %HackingLabel
@onready var game_end_label: MarginContainer = $GameEndLabel

@onready var win_label: AnimatedLabel = %WinLabel
@onready var fail_label: AnimatedLabel = %FailLabel


func _ready() -> void:
	toggle_visibility_loading(false)
	toggle_visibility_endgame(false)

func toggle_visibility_loading(on : bool) -> void:
	sprite_2d.visible = on
	hacking_label.visible = on

func toggle_visibility_endgame(on : bool) -> void:
	game_end_label.visible = on

func start_loading():
	toggle_visibility_loading(true)
	animation_player.play("load")

func stop_loading():
	toggle_visibility_loading(false)
	animation_player.stop()

func show_win():
	game_end_label.show()
	win_label.show()
	fail_label.hide()
	win_label.animate()

func show_fail():
	game_end_label.show()
	fail_label.show()
	win_label.hide()
	fail_label.animate()
