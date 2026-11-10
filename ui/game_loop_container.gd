extends VBoxContainer
class_name GameLoopContainer

var hacking_array : Array[bool] = []

const HACKING_ROW = preload("uid://djfgeewdao4as")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	_populate_hacking_array()
	_build_hacking_rows()
	#for child in get_children():
		#print(child.side)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _populate_hacking_array(length : int = 13) -> void:
	# 50/50 split for now; maybe we need to change this in the future,
	# e.g. to have a higher change of same booleans in a row
	for i in range(length):
		hacking_array.append(randi_range(0,1))

func _build_hacking_rows():
	for i in range(hacking_array.size()):
		var side = hacking_array[i]
		var row : HackingRow = HACKING_ROW.instantiate()
		row.set_hacking_row(side, i)
		self.add_child(row)
