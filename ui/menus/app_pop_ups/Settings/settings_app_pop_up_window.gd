class_name SettingsAppPopUpWindow extends AppPopUpWindow

@onready var mouse_sens_setting: SettingsLavelWithSlider = %MouseSensSetting
@onready var music_setting: SettingsLavelWithSlider = %MusicSetting
@onready var effects_setting: SettingsLavelWithSlider = %EffectsSetting

func _ready() -> void:
	super()
	mouse_sens_setting.value_changed.connect(on_mouse_sens_setting_changed)
	music_setting.value_changed.connect(on_music_setting_changed)
	effects_setting.value_changed.connect(on_effects_setting_changed)

func on_mouse_sens_setting_changed(new_value: float) -> void:
	MouseManager.change_sensitivity(new_value)

func on_music_setting_changed(new_value: float) -> void:
	MusicManager.change_volume(new_value)

func on_effects_setting_changed(new_value: float) -> void:
	SoundManager.change_volume(new_value)
