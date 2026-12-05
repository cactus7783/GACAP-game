extends Node

@onready var defeatUI: Control = $DefeatUI
@onready var scoreLablel: Label = $Container/score



var enemySpeed:float

@export var accelerationValue: float = 0.5


var score: int = 0


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	scoreLablel.text = str(score)
	pass



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	defeatUI.hide()
	get_tree().paused = false
	score = 0
	enemySpeed = 200


# Called every frame. 'delta' is the elapsed time since the previous frame.



func onDefeat():
	defeatUI.show()
	get_tree().paused = true
