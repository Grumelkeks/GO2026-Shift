class_name FilesAppPopUpWindow extends AppPopUpWindow

@onready var files_container: VBoxContainer = %FilesContainer

func _ready() -> void:
	super()
	connect_files()

func connect_files() -> void:
	for file in files_container.get_children():
		var clickable_file : ClickableFile = file as ClickableFile
		if clickable_file:
			clickable_file.activate()
