extends VBoxContainer
class_name GameLoopContainer

signal done(won: bool)
signal ran_into_branch

@export var row_count: int = 49
@export var lock_duration: float = 1.0
@export var row_pointer_time: float = 1.2

var bit_map : Array[bool] = []
var hacking_array : Array[HackingRow] = []
var current_hack_pointer : int = 0
var game_active : bool = false

# number of sideless trunk pieces appended to the array
var warmup_count : int = 3

const HACKING_ROW = preload("uid://djfgeewdao4as")

func initialize() -> void:
	self.show()
	game_active = false
	clear()
	_populate_bit_map(row_count)

func build_ui(wait_time : float = 0.0, at_a_time : int = 1, increase_over_time : int = 0, increase_cap : int = 5) -> void:
	await _build_hacking_rows(wait_time, at_a_time, increase_over_time, increase_cap)

func start_game():
	game_active = true
	process_mode = Node.PROCESS_MODE_INHERIT

func disable() -> void:
	game_active = false
	process_mode = Node.PROCESS_MODE_DISABLED

func hide_visuals() -> void:
	self.hide()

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

func _build_hacking_rows(wait_time : float = 0.0, _at_a_time : int = 1, increase_over_time : int = 0, increase_cap : int = 5):
	var count = 0
	var at_a_time = _at_a_time
	for i in range(bit_map.size()):
		# For animating, so not all appear at the same time
		if count >= at_a_time:
			SoundManager.play_beep()
			at_a_time += increase_over_time
			clamp(at_a_time, 1, increase_cap)
			count = 0
			await get_tree().create_timer(wait_time).timeout
		count += 1
		
		var side = bit_map[i]
		var row : HackingRow = HACKING_ROW.instantiate()
		row.set_hacking_row(side, i)
		hacking_array.append(row)
		self.add_child(row)
		row.pointer_done.connect(on_pointer_done)
	
	# Add n sideless trunk pieces as warmup
	for i in range(warmup_count):
		var row : HackingRow = HACKING_ROW.instantiate()
		row.set_hacking_row(HackingRow.SIDE.None, bit_map.size() + i)
		hacking_array.append(row)
		self.add_child(row)
		
	# So we can begin from the end and pop
	current_hack_pointer = hacking_array.size() - 1
	
	hacking_array[current_hack_pointer].set_current()
	hacking_array[current_hack_pointer - 1].set_next(row_pointer_time)

func on_pointer_done() -> void:
	_process_input(HackingRow.SIDE.None)

func _wrong_side() -> void:
	SoundManager.play_error()
	ran_into_branch.emit()
	lock_game(lock_duration)

func lock_game(duration: float) -> void:
	game_active = false
	process_mode = PROCESS_MODE_DISABLED
	ShaderManager.activate_error()
	await get_tree().create_timer(duration).timeout
	ShaderManager.deactivate_error()
	process_mode = PROCESS_MODE_INHERIT
	game_active = true

func _fail():
	game_active = false
	done.emit(false)

func _win():
	game_active = false
	done.emit(true)

func _next(_side : HackingRow.SIDE):
	SoundManager.play_beep()
	current_hack_pointer -= 1
	# pop the last 
	var current_row = hacking_array.pop_back()
	current_row.complete_row()
	if current_hack_pointer >= 1:
		hacking_array[current_hack_pointer].set_current(hacking_array[current_hack_pointer].opposite_side())
		hacking_array[current_hack_pointer - 1].set_next(row_pointer_time)

func _process_input(side : HackingRow.SIDE):
	if not game_active:
		return
	if side == HackingRow.SIDE.None:
		_wrong_side()
	# Assert: 1 -> right, 0 -> left
	# We never get to -1 because of the winning condition check later
	if hacking_array[current_hack_pointer - 1].check_for_collision(side):
		_wrong_side()
		#_fail()
	else:
		_next(side)
		if current_hack_pointer == 0:
			_win()

func _input(event: InputEvent) -> void:
	if game_active == false:
		return
	if event.is_action_pressed("shift"):
		_process_input(HackingRow.SIDE.Left)
		#match event.location:
			#SIDE_TOP: # No idea why top and not left???
				#_process_input(HackingRow.SIDE.Left)
			#SIDE_RIGHT:
				#_process_input(HackingRow.SIDE.Right)
	if event.is_action_pressed("y"):
		_process_input(HackingRow.SIDE.Right)
	# TODO: Implementation for alternative controls (e.g. A & D)
