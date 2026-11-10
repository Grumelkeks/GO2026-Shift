extends HBoxContainer
class_name HackingRow

@export var tree_trunk := "|<>|"
@export var left_branch := "<<<<"
@export var right_branch := ">>>>"
@export var character := "@"

@onready var label_l: Label = $TreeContainer/LabelL
@onready var label_m: Label = $TreeContainer/LabelM
@onready var label_r: Label = $TreeContainer/LabelR
@onready var row_num_l: Label = $RowNumL
@onready var row_num_r: Label = $RowNumR


var side : bool = 0
var number : int = 1
var current : bool = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	_build_row(side, current)

func set_hacking_row(_side : bool, _number : int):
	side = _side
	number = _number

func _build_row(_side : bool, _current : bool) -> void:
	# Assert: 1 -> right, 0 -> left
	label_m.text = tree_trunk
	if _side: # right
		label_r.text = right_branch
		if _current:
			label_l.text = character
	else: # left
		label_l.text = left_branch
		if _current:
			label_r.text = character
	
	row_num_l.text = str(number)
	row_num_r.text = str(number)
