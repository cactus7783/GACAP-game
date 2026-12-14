extends Control

@onready var main: CenterContainer = $"Main"
@onready var settings: CenterContainer = $"Settings"

@onready var labelPMultiply: Label = $"Settings/VBoxContainer/PMultiply"
@onready var sliderPMultiply: Slider = $"Settings/VBoxContainer/PMultiplySlider"

@onready var playerParticles: CPUParticles2D = $"Player/prticleEffect"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	get_tree().paused = false
	Global.loadGame()
	sliderPMultiply.value = Global.particlesmultiply
	labelPMultiply.text = "Particles multiply: " + str(sliderPMultiply.value)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_start_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/GameScene.tscn");



func _on_settings_pressed() -> void:
	main.hide()
	settings.show()


func _on_back_pressed() -> void:
	main.show()
	settings.hide()
	Global.SaveGame()


func _on_p_multiply_slider_value_changed(value: float) -> void:
	labelPMultiply.text = "Particles multiply: " + str(value)
	Global.particlesmultiply = value
	playerParticles.amount = Global.deafultPlayerParticles * value


func _on_exit_pressed() -> void:
	get_tree().quit()