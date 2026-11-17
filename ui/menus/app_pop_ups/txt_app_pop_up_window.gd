extends "res://ui/menus/app_pop_ups/app_pop_up_window.gd"

@onready var highscore_label: Label = %HighscoreLabel
@onready var last_score_label: Label = %LastScoreLabel

@onready var grid_container: GridContainer = $MarginContainer/NinePatchRect/DataContainer/VBoxContainer/GridContainer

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
		var label = Label.new()
		if GlobalVariables.minigames_unlocked_list.get(minigame_name) == false:
			label.text = "hidden"
			label.add_theme_color_override("font_color", Color("878787"))
		else:
			label.text = minigame_name
			label.add_theme_color_override("font_color", Color("292929"))
		
		label.size_flags_horizontal = 2
		grid_container.add_child(label)
	
