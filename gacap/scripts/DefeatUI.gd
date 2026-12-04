extends Node

@onready var labelMainMenu: Label = $"Label"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	labelMainMenu.hide()
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass



func _on_main_menu_pressed() -> void:
	labelMainMenu.show()
	pass # Replace with function body.


func _on_restart_pressed() -> void:
	get_tree().reload_current_scene()
	pass # Replace with function body.
