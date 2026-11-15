class_name Desktop extends Control

signal app_pressed(name: String)

@onready var input_row: InputRow = %InputRow

var app_list : Array[String] = []

func _ready() -> void:
	init_app_list()
	
	_connect_apps()
	_connect_input_row()

func init_app_list() -> void:
	for child in get_children():
		var app : IconFakeButton = child as IconFakeButton
		if app:
			app_list.append(app.app_resource.app_name)
	
	app_list.append("terminal")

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
	push_warning("%s! This is not implemented yet" % [command])
	if app_list.has(command):
		app_pressed.emit(command)

func activate() -> void:
	process_mode = Node.PROCESS_MODE_INHERIT
	visible = true

func deactivate() -> void:
	process_mode = Node.PROCESS_MODE_DISABLED
	visible = false
