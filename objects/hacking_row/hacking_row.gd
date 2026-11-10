extends HBoxContainer
class_name HackingRow

@export var tree_trunk := "|<>|"
@export var left_branch := "<<<<"
@export var right_branch := ">>>>"
@export var character := "@"

@onready var label_l: Label = $TreeContainer/LabelL
@onready var label_m: Label = $TreeContainer/LabelM
@onready var label_r: Label = $TreeContainer/LabelR

@onready var pointer_l: Label = $TreeContainer/PointerL
@onready var pointer_r: Label = $TreeContainer/PointerR

@onready var row_num_l: Label = $RowNumL
@onready var row_num_r: Label = $RowNumR

var labels : Array[Label] = []

var side : bool = 0
# if sideless == 1 -> generates without a side
# (so the tree starts without branches)
var sideless : bool = 0
# the n-th hacking row; starts at the highest and goes to 0
var number : int = 1
var current : bool = 0 #deprecated

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	labels = [label_l, label_m, label_r, pointer_l, pointer_r, row_num_l, row_num_r]
	_reset_row()
	_build_row()

func set_hacking_row(_side : bool, _number : int, _sideless : bool = 0):
	side = _side
	number = _number
	sideless = _sideless

func _reset_row():
	for label in labels:
		label.text = ""

func _build_row() -> void:
	# Assert: 1 -> right, 0 -> left
	row_num_l.text = str(number)
	row_num_r.text = str(number)
	label_m.text = tree_trunk
	
	if sideless:
		return
	if side: # right
		label_r.text = right_branch
	else: # left
		label_l.text = left_branch
	

func set_current(_side : bool = 0):
	for label in labels:
		label.modulate = Color(1.0, 1.0, 1.0, 0.2)
		
	if _side: # right
		label_r.text = character
	else: # left
		label_l.text = character
	# reset pointers
	pointer_l.text = ""
	pointer_r.text = ""

func set_next():
	pointer_l.text = ">   "
	pointer_r.text = "   <"

func check_for_collision(_side) -> bool:
	if sideless:
		return false
	
	if _side == side:
		return true
	else:
		return false
