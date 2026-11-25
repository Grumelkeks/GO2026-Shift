class_name MinigameGearShift extends Minigame

@onready var gear_shifter: GearShifter = %GearShifter

func _ready() -> void:
	super()
	SoundManager.keystrok_audio_active = false
	gear_shifter.shift_gear.connect(on_shift_gear)

func _won() -> void:
	SoundManager.keystrok_audio_active = true
	super()

func _lost() -> void:
	SoundManager.keystrok_audio_active = true
	super()

func on_shift_gear(new_gear: GearShifter.GEARS) -> void:
	pass
