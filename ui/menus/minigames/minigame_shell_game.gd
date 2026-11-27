extends Minigame

@export var cup_number : int = 3
@export var shuffle_count : int = 5
@export var shuffle_time : float = 0.2
@export var max_cup_number : int = 5
@export var max_shuffle_count : int = 20
@export var min_shuffle_time : float = 0.1

@export var pause_time : float = 0.1
@export var start_pause_time : float = 1.0

@export var cup_spawn_center : Vector2 = Vector2(318, 180)
@export var cup_spawn_distance : float = 106

@onready var control: Control = $VBoxContainer/Control

const SHIFTING_CUP = preload("uid://bck56ctp3jfqf")

var cups : Array[FakeButton] = []
var winning_cup : ShiftingCup

var tween_1 : Tween
var tween_2 : Tween

func _ready() -> void:
	super()
	_generate()
	_set_cups()
	_disable_cups()
	await get_tree().create_timer(start_pause_time).timeout
	_lower_cups()
	# just one more timer, it will fix everything
	await get_tree().create_timer(1.0).timeout
	await _shuffle()
	_enable_cups()

func _set_difficulty(number : int) -> void:
	cup_number += clamp(floor(float(number)/6), 0, max_cup_number)
	shuffle_count += clamp(floor(float(number)/4), 0, max_shuffle_count)
	shuffle_time -= clamp(float(number)/4 * 0.01, min_shuffle_time, 1.0)

func _generate():
	var spawn_offset = (cup_spawn_distance * (cup_number - 1)) / 2
	var spawn_position = Vector2(cup_spawn_center.x - spawn_offset, cup_spawn_center.y)
	for i in range(cup_number):
		var cup = SHIFTING_CUP.instantiate()
		cup.position = spawn_position
		control.add_child(cup)
		cups.append(cup)
		spawn_position.x += cup_spawn_distance

func _shuffle():
	# Always use winning cup for first shuffle (Had runs with only the other cups switching)
	cups.shuffle()
	var cup_idx: int = 0
	var cup: FakeButton = cups[cup_idx]
	while cup == winning_cup:
		cup_idx += 1
		cup = cups[cup_idx]
	await _switch_cups(cup, winning_cup)
	
	for i in range(shuffle_count - 1):
		cups.shuffle()
		await _switch_cups(cups.front(), cups.back())

func _switch_cups(cup_1 : FakeButton, cup_2 : FakeButton):
	SoundManager.play_whoosh()
	var average_position = (cup_1.position + cup_2.position) / 2
	var target_1 = cup_2.position
	var sub_target_1 = average_position + Vector2(0, 32)
	var target_2 = cup_1.position
	var sub_target_2 = average_position + Vector2(0, -32)
	_reset_tweens()
	tween_1.tween_property(cup_1, "position", sub_target_1, shuffle_time / 2)
	tween_2.tween_property(cup_2, "position", sub_target_2, shuffle_time / 2)
	await tween_1.finished
	_reset_tweens()
	tween_1.tween_property(cup_1, "position", target_1, shuffle_time / 2)
	tween_2.tween_property(cup_2, "position", target_2, shuffle_time / 2)
	await get_tree().create_timer(shuffle_time + pause_time).timeout

func _lower_cups() -> void:
	for cup in cups:
		cup.lower_cup()

func _disable_cups() -> void:
	for cup in cups:
		cup.monitoring = false

func _enable_cups() -> void:
	for cup in cups:
		cup.monitoring = true

func _set_cups() -> void:
	cups.shuffle()
	var first = true
	for cup in cups:
		if first:
			_set_cup(cup, true)
			first = false
		else:
			_set_cup(cup, false)

func _set_cup(cup : ShiftingCup, win : bool):
	cup.set_state(win)
	match win:
		true:
			winning_cup = cup
			cup.pressed.connect(func(): _deferred_win(cup, true))
		false:
			cup.pressed.connect(func(): _deferred_win(cup, false))

func _deferred_win(cup : ShiftingCup, win : bool) -> void:
	await cup.lift_cup()
	if win:
		_won()
	else:
		await winning_cup.lift_cup()
		_lost()

func _reset_tweens() -> void:
	if tween_1:
		tween_1.kill()
	if tween_2:
		tween_2.kill()
	
	tween_1 = create_tween().set_ease(Tween.EASE_IN_OUT).set_trans(Tween.TRANS_QUAD)
	tween_2 = create_tween().set_ease(Tween.EASE_IN_OUT).set_trans(Tween.TRANS_QUAD)
