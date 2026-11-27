class_name FilesAppPopUpWindow extends AppPopUpWindow

@onready var files_container: VBoxContainer = %FilesContainer

func _ready() -> void:
	super()
	connect_files()

func connect_files() -> void:
	for file: ClickableFile in files_container.get_children():
		file.activate()
