extends Node

@onready var defeatUI: Control = $DefeatUI


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	defeatUI.hide()
	get_tree().paused = false
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func onDefeat():
	defeatUI.show()
	get_tree().paused = true