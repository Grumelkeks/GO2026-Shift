class_name StickyKeyAppPopUpWindow extends AppPopUpWindow

@onready var task_container: VBoxContainer = %TaskContainer

enum TASKS {
	Groceries,
	Hack,
	InfHack,
}

var start_text: String = "TODO:"

var task_text: Dictionary[TASKS, String] = {
	TASKS.Groceries: "Buy Groceries",
	TASKS.Hack: "Hack into server\n\tHint: hack.exe",
	TASKS.InfHack: "Try new infinite server hack",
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
				bbcode = "-" + strike_through(bbcode)
		else:
			bbcode = "- " + bbcode
		
		if prev_shown_tasks.has(task):
			add_label(bbcode)
		else:
			prev_shown_tasks.append(task)
			add_label(bbcode, 2.0)

func add_label(bbcode: String, duration: float = 0.0) -> void:
	var label: TodoLabel = TodoLabel.new()
	label.fit_content = true
	label.parse_bbcode(bbcode)
	task_container.add_child(label)
	if duration > 0.0:
		label.animate(duration)

func add_label_animated() -> void:
	pass

func _clear() -> void:
	for label: RichTextLabel in task_container.get_children():
		label.queue_free()

func strike_through(bbcode: String) -> String:
	var bbcode_array = bbcode.split("\n\t")
	return "[s] " + bbcode_array[0] + " [/s]"

func complete_task(task: TASKS) -> void:
	completed_tasks.append(task)
	match task:
		TASKS.Hack:
			shown_tasks.append(TASKS.InfHack)
