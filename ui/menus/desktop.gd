class_name Desktop extends Control

signal app_pressed(name: String)

@onready var input_row: InputRow = %InputRow

@onready var txt_app_pop_up_window: PopUpWindow = $PopUps/TxtAppPopUpWindow
@onready var credits_app_pop_up_window: PopUpWindow = $PopUps/CreditsAppPopUpWindow
@onready var browser_app_pop_up_window: PopUpWindow = $PopUps/BrowserAppPopUpWindow
@onready var settings_app_pop_up_window: PopUpWindow = $PopUps/SettingsAppPopUpWindow


func _ready() -> void:
	_connect_apps()
	_connect_input_row()

func _connect_apps() -> void:
	for child in get_children():
		var app : IconFakeButton = child as IconFakeButton
		if app:
			app.pressed.connect(on_app_pressed.bind(app.app_resource.app_name))

func _connect_input_row() -> void:
	input_row.focus()
	input_row.command_submitted.connect(on_input_row_command_submitted)

func on_app_pressed(app_name: String) -> void:
	app_pressed.emit(app_name)

func on_input_row_command_submitted(_prompt: String, command: String) -> void:
	app_pressed.emit(command)

func activate() -> void:
	process_mode = Node.PROCESS_MODE_INHERIT

func deactivate() -> void:
	process_mode = Node.PROCESS_MODE_DISABLED
