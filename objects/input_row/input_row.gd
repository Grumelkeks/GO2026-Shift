class_name InputRow extends HBoxContainer

signal command_submitted(prompt: String, command: String)

@export var start_prompt : String = ""

@onready var prompt_label: Label = %PromptLabel
@onready var command_input: LineEdit = %CommandInput

var current_prompt: String = start_prompt

var count : int = 0;
var past_commands : Array[String] = []

func _ready() -> void:
	current_prompt = start_prompt
	prompt_label.text = current_prompt
	
	command_input.text_submitted.connect(on_command_input_text_submitted)
	
	MouseManager.active_changed.connect(
		func(active: bool):
			if active:
				focus()
			else:
				unfocus()
				)

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("up_arrow"):
		if not past_commands.is_empty():
			increment_count()
			get_last_command()
	elif event.is_action_pressed("down_arrow"):
		if not past_commands.is_empty():
			decrement_count()
			get_last_command()

func get_last_command() -> void:
	command_input.text = past_commands[-count]
	await get_tree().process_frame
	command_input.caret_column = past_commands[-count].length()

func reset_count() -> void:
	count = 0

func increment_count() -> void:
	count += 1 if count < past_commands.size() else 0

func decrement_count() -> void:
	count -= 1 if count > 1 else 0

func clear() -> void:
	command_input.clear()

func _notification(what: int) -> void:
	if what == NOTIFICATION_UNPAUSED:
		if MouseManager.active:
			command_input.grab_focus()

func on_command_input_text_submitted(new_text: String) -> void:
	reset_count()
	if past_commands.is_empty() or past_commands.back() != new_text:
		past_commands.append(new_text)
	command_submitted.emit(current_prompt, new_text)
	
	clear()

func focus() -> void:
	visible = true
	command_input.grab_focus()

func unfocus() -> void:
	visible = false
	command_input.release_focus()
