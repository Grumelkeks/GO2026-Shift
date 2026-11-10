class_name HistoryOutputContainer extends VBoxContainer

signal start
signal done

const WELCOME_TEXT = "Shift Control [Version 1.0]
(c) Togru Studios. All rights reserved.

To see allowed commands type 'help'
"

func _ready() -> void:
	clear()
	add_welcome_text()

func clear() -> void:
	for child in get_children():
		var label_child : Label = child as Label
		if label_child:
			label_child.queue_free()

func add_welcome_text() -> void:
	add_animated_history_line(WELCOME_TEXT)

func init_label(label: Label, text: String) -> void:
	label.text = text
	label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	add_child(label)
	move_child(label, label.get_index()-1)

func add_history_line(text: String) -> void:
	start.emit()
	var label := Label.new()
	init_label(label, text)
	done.emit()

func add_animated_history_line(text: String) -> void:
	clear()
	
	start.emit()
	var animated_label := AnimatedLabel.new()
	init_label(animated_label, text)
	animated_label.animate()
	animated_label.animation_finished.connect(on_animated_label_animation_finished)

func on_animated_label_animation_finished() -> void:
	done.emit()
