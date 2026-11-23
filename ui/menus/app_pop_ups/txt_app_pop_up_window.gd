class_name TxtAppPopUpWindow extends AppPopUpWindow

signal start_game(name: String)

@onready var highscore_label: Label = %HighscoreLabel
@onready var last_score_label: Label = %LastScoreLabel

@onready var grid_container: GridContainer = $MarginContainer/NinePatchRect/DataContainer/VBoxContainer/GridContainer

const CLICKABLE_LABEL = preload("uid://dpi1qeiys1xdp")

func open(_data: String = "", duration: float = 0.4) -> void:
	_update()
	super(_data, duration)

func _update():
	if GlobalVariables.hacking_rows_highscore == 0:
		highscore_label.text = "You haven't played yet - start hack.exe to play"
		last_score_label.text = ""
	else:
		highscore_label.text = "Highscore: " + str(GlobalVariables.hacking_rows_highscore)
		last_score_label.text = "Last Score: " + str(GlobalVariables.hacking_rows_completed)
	
	for child in grid_container.get_children():
		child.queue_free()
	
	for minigame_name in GlobalVariables.minigames_unlocked_list.keys():
		var label: ClickableLabel = CLICKABLE_LABEL.instantiate()
		label.start_game.connect(on_label_start_game)
		label.size_flags_horizontal = 2
		grid_container.add_child(label)
		if GlobalVariables.minigames_unlocked_list.get(minigame_name) == false:
			label.set_clickable_text("hidden")
			label.add_theme_color_override("font_color", Color("878787"))
		else:
			label.set_clickable_text(minigame_name)
			label.activate()
			label.add_theme_color_override("font_color", Color("292929"))

func on_label_start_game(game_name: String) -> void:
	start_game.emit(game_name)
