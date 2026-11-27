class_name Desktop extends Control

signal app_pressed(name: String)

@onready var input_row: InputRow = %InputRow

@onready var txt_app_pop_up_window: TxtAppPopUpWindow = %TxtAppPopUpWindow
@onready var credits_app_pop_up_window: AppPopUpWindow = %CreditsAppPopUpWindow
@onready var browser_app_pop_up_window: AppPopUpWindow = %BrowserAppPopUpWindow
@onready var settings_app_pop_up_window: AppPopUpWindow = %SettingsAppPopUpWindow
@onready var sticky_note_app_pop_up_window: StickyKeyAppPopUpWindow = %StickyNoteAppPopUpWindow
@onready var files_app_pop_up_window: FilesAppPopUpWindow = %FilesAppPopUpWindow

@onready var inf_hack_button: IconFakeButton = %InfHackButton
@onready var files_button: IconFakeButton = $FilesButton

var tween: Tween

func _ready() -> void:
	_connect_apps()
	_connect_input_row()
	
	txt_app_pop_up_window.start_game.connect(on_app_pressed)
	
	sticky_note_app_pop_up_window.activate.connect(on_sticky_note_activate)
	inf_hack_button.deactivate()
	
	push_error("Reactivate for final release")
	#files_button.deactivate()
	#files_button.lock()

func on_sticky_note_activate(task: StickyKeyAppPopUpWindow.TASKS) -> void:
	match task:
		StickyKeyAppPopUpWindow.TASKS.InfHack:
			inf_hack_button.activate(2.5)
			files_button.activate(3.5)
		StickyKeyAppPopUpWindow.TASKS.Files:
			files_button.unlock()

func _connect_apps() -> void:
	for child in get_children():
		var app : IconFakeButton = child as IconFakeButton
		if app:
			app.pressed.connect(on_app_pressed.bind(app.app_resource.app_name))

func _connect_input_row() -> void:
	input_row.command_submitted.connect(on_input_row_command_submitted)

func on_app_pressed(app_name: String) -> void:
	app_pressed.emit(app_name)

func on_input_row_command_submitted(_prompt: String, command: String) -> void:
	app_pressed.emit(command)

func _reset_tween() -> void:
	if tween:
		tween.kill()
	tween = create_tween().set_ease(Tween.EASE_IN_OUT).set_trans(Tween.TRANS_CUBIC)

func activate(duration: float = 1.0) -> void:
	process_mode = Node.PROCESS_MODE_INHERIT
	visible = true
	if duration > 0.0:
		modulate = Color(1.0, 1.0, 1.0, 0.0)
		_reset_tween()
		tween.tween_property(self, "modulate", Color(1.0, 1.0, 1.0, 1.0), duration)
		await tween.finished
	sticky_note_app_pop_up_window.update_tasks()

func deactivate() -> void:
	process_mode = Node.PROCESS_MODE_DISABLED
	visible = false
