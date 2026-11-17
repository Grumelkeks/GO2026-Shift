class_name StickyKeyAppPopUpWindow extends AppPopUpWindow

@onready var todo_label: RichTextLabel = %TodoLabel

var start_text: String = "TODO:\n"

var tasks: Dictionary[String, Dictionary] = {
	"groceries": {"main": "-[s] Buy Groceries [/s]"},
	"hack": {"main": "- Hack into server", "hint": "Hint: hack.exe"},
	"inf_hack": {"main": "- Try new infinite server hack"},
}

var tween_label: Tween

func _ready() -> void:
	super()
	scale = Vector2(1.0, 1.0)
	init_todo()

func close(_duration: float = 0.2) -> void:
	pass

func init_todo() -> void:
	todo_label.clear()
	append_todo(start_text)
	append_todo(get_task_string(tasks["groceries"]))
	append_todo(get_task_string(tasks["hack"]), 4.0)

func update_todo() -> void:
	if GlobalVariables.game_won:
		append_todo(get_task_string(tasks["inf_hack"]), 4.0)

func get_task_string(task: Dictionary) -> String:
	var text: String = ""
	text += task["main"] + "\n"
	if task.has("hint"):
		text += "\t" + task["hint"] + "\n"
	return text

func append_todo(text: String, duration: float = 0) -> void:
	todo_label.append_text(text)
	if duration > 0:
		_reset_tween_label()
		tween_label.tween_property(todo_label, "visible_ratio", 1.0, duration)
	else:
		todo_label.visible_ratio = 1.0

func _reset_tween_label() -> void:
	if tween_label:
		tween_label.kill()
	tween_label = create_tween().set_ease(Tween.EASE_IN_OUT).set_trans(Tween.TRANS_LINEAR)

func strike_thorugh_text(text: String) -> String:
	return "[s]" + text + "[/s]"
