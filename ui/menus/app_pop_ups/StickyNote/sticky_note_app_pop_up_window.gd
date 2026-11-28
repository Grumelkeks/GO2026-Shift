class_name StickyKeyAppPopUpWindow extends AppPopUpWindow

signal activate(task: TASKS)

@onready var task_container: VBoxContainer = %TaskContainer

enum TASKS {
	Groceries,
	Hack,
	InfHack,
	Files,
}

var start_text: String = "TODO:"

var task_text: Dictionary[TASKS, String] = {
	TASKS.Groceries: "Buy Groceries",
	TASKS.Hack: "Hack into server\n\tHint: hack.exe",
	TASKS.InfHack: "Hack into admin\n\tHint: admin.exe",
	TASKS.Files: "Open the files"
}

var prev_shown_tasks: Array[TASKS] = [
	TASKS.Groceries,
]

var shown_tasks: Array[TASKS] = [
	TASKS.Groceries,
	TASKS.Hack,
]

var completed_tasks: Array = [
	TASKS.Groceries,
]

func _ready() -> void:
	super()
	scale = Vector2(1.0, 1.0)
	_clear()

func update_tasks() -> void:
	_clear()
	add_label(start_text)
	for task in shown_tasks:
		var bbcode : String = task_text[task]
		if completed_tasks.has(task):
			if prev_shown_tasks.has(task):
				bbcode = "-" + await strike_through(bbcode)
			else:
				bbcode = "-" + await strike_through(bbcode, 1.0)
		else:
			bbcode = "- " + bbcode
		
		if prev_shown_tasks.has(task):
			add_label(bbcode)
		else:
			prev_shown_tasks.append(task)
			add_label(bbcode, 2.0)

func add_label(bbcode: String, duration: float = 0.0) -> TodoLabel:
	var label: TodoLabel = TodoLabel.new()
	label.fit_content = true
	label.parse_bbcode(bbcode)
	task_container.add_child(label)
	if duration > 0.0:
		label.animate(duration)
	
	return label

func delete_label(label: TodoLabel) -> void:
	task_container.remove_child(label)

func _clear() -> void:
	for label: RichTextLabel in task_container.get_children():
		label.queue_free()

func strike_through(bbcode: String, duration: float = 0.0) -> String:
	var bbcode_array = bbcode.split("\n\t")
	if bbcode_array.size() <= 1 or duration <= 0.0:
		pass
	else:
		await animate_char_removal(bbcode, bbcode_array[1].length(), duration)
		
	return "[s] " + bbcode_array[0] + " [/s]"

func animate_char_removal(bbcode: String, count: int, duration: float) -> void:
	var erased_char: String = bbcode[bbcode.length() - 1]
	while erased_char != "\n":
		bbcode = bbcode.erase(bbcode.length() - 1)
		var temp_label = add_label("- " + bbcode)
		await get_tree().create_timer(duration/count).timeout
		delete_label(temp_label)
		erased_char = bbcode[bbcode.length() - 1]

func show_task(task: TASKS) -> void:
	shown_tasks.append(task)
	activate.emit(task)

func force_complete_files_task(task: TASKS) -> void:
	if completed_tasks.has(task):
		return
	completed_tasks.append(task)
	show_task(task)

func complete_task(task: TASKS) -> void:
	if completed_tasks.has(task):
		return
	completed_tasks.append(task)
	
	match task:
		TASKS.Hack:
			show_task(TASKS.InfHack)
