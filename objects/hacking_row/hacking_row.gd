extends HBoxContainer
class_name HackingRow

signal pointer_done()

enum SIDE {
	Left = 0,
	Right = 1,
	None = 2,
}

@export var tree_trunk := "|<>|"
@export var left_branch := ">>>>"
@export var right_branch := "<<<<"
@export var character := "@"

@onready var pointer_l: AnimatedLabel = %PointerL
@onready var label_l: Label = %LabelL
@onready var label_m: Label = %LabelM
@onready var label_r: Label = %LabelR
@onready var pointer_r: AnimatedLabel = %PointerR

@onready var row_num_l: Label = %RowNumL
@onready var row_num_r: Label = %RowNumR

var labels : Array[Label] = []

var side : SIDE = SIDE.Left
# the n-th hacking row; starts at the highest and goes to 0
var number : int = 1

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	labels = [label_l, label_m, label_r, pointer_l, pointer_r, row_num_l, row_num_r]
	_reset_row()
	_build_row()
	
	pointer_l.set_visibility(0.0)
	pointer_r.set_visibility(0.0)

func set_hacking_row(_side : SIDE, _number : int):
	side = _side
	number = _number

func _reset_row():
	for label in labels:
		label.text = ""

func _build_row() -> void:
	# Assert: 1 -> right, 0 -> left
	row_num_l.text = str(number)
	row_num_r.text = str(number)
	label_m.text = tree_trunk
	pointer_l.text = "--->"
	pointer_r.text = "<---"
	
	match side:
		SIDE.Right: 
			label_r.text = right_branch
		SIDE.Left:
			label_l.text = left_branch
		SIDE.None:
			return
	

func set_current(_side : SIDE = SIDE.Left):
	for label in labels:
		label.modulate = Color(1.0, 1.0, 1.0, 0.2)
	
	match _side:
		SIDE.Right: 
			label_r.text = character
		SIDE.Left:
			label_l.text = character
	# reset pointers
	pointer_l.set_visibility(0.0)
	pointer_r.set_visibility(0.0)

func set_next(duration: float = 1.2):
	pointer_l.delete_char_animated(AnimatedLabel.DIRS.Left, duration)
	pointer_r.delete_char_animated(AnimatedLabel.DIRS.Right, duration)
	pointer_l.animation_finished.connect(func(): pointer_done.emit())

func complete_row():
	GlobalVariables.hacking_rows_completed += 1
	queue_free()

func opposite_side() -> SIDE:
	match side:
		SIDE.Left:
			return SIDE.Right
		_:
			return SIDE.Left

func check_for_collision(_side : SIDE) -> bool:
	if _side == side:
		return true
	else:
		return false
