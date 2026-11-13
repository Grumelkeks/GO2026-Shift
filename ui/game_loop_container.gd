extends VBoxContainer
class_name GameLoopContainer

signal done(won: bool)

@export var row_count: int = 49

var bit_map : Array[bool] = []
var hacking_array : Array[HackingRow] = []
var current_hack_pointer : int = 0

# number of sideless trunk pieces appended to the array
var warmup_count : int = 3

const HACKING_ROW = preload("uid://djfgeewdao4as")

func setup() -> void:
	clear()
	_populate_bit_map(row_count)
	_build_hacking_rows()

func clear() -> void:
	for child in get_children():
		child.queue_free()
	bit_map = []
	hacking_array = []
	GlobalVariables.reset_stats()

func _populate_bit_map(length : int = 13) -> void:
	# 50/50 split for now; maybe we need to change this in the future,
	# e.g. to have a higher change of same booleans in a row
	for i in range(length):
		bit_map.append(randi_range(0,1))

func _build_hacking_rows():
	for i in range(bit_map.size()):
		var side = bit_map[i]
		var row : HackingRow = HACKING_ROW.instantiate()
		row.set_hacking_row(side, i)
		hacking_array.append(row)
		self.add_child(row)
	
	# Add n sideless trunk pieces as warmup
	for i in range(warmup_count):
		var row : HackingRow = HACKING_ROW.instantiate()
		row.set_hacking_row(HackingRow.SIDE.None, bit_map.size() + i)
		hacking_array.append(row)
		self.add_child(row)
		
	# So we can begin from the end and pop
	current_hack_pointer = hacking_array.size() - 1
	
	hacking_array[current_hack_pointer].set_current()
	hacking_array[current_hack_pointer - 1].set_next()

func _fail():
	done.emit(false)

func _win():
	done.emit(true)

func _next(side : HackingRow.SIDE):
	current_hack_pointer -= 1
	# pop the last 
	var current_row = hacking_array.pop_back()
	current_row.complete_row()
	hacking_array[current_hack_pointer].set_current(side)
	hacking_array[current_hack_pointer - 1].set_next()

func _process_input(side : HackingRow.SIDE):
	# Assert: 1 -> right, 0 -> left
	# We never get to -1 because of the winning condition check later
	if hacking_array[current_hack_pointer - 1].check_for_collision(side):
		_fail()
	else:
		_next(side)
		if current_hack_pointer == 0:
			_win()

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("shift"):
		match event.location:
			SIDE_TOP: # No idea why top and not left???
				_process_input(HackingRow.SIDE.Left)
			SIDE_RIGHT:
				_process_input(HackingRow.SIDE.Right)
	if event.is_action_pressed("y"):
		_process_input(HackingRow.SIDE.Right)
	# TODO: Implementation for alternative controls (e.g. A & D)
