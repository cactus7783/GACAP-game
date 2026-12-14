extends Node

var difficulty: float = 4

var particlesmultiply: float = 1

var enemySpeed: float

var deafultPlayerParticles: int = 200
var deafultEnemyParticles: int = 50

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	enemySpeed = difficulty
	pass


func SaveGame():
	var save_data = {
		"PMultiply": particlesmultiply,
	}
	var file = FileAccess.open("user://save.json", FileAccess.WRITE)

	file.store_string(JSON.stringify(save_data))

	file.close()

func loadGame():
	if not FileAccess.file_exists("user://save.json"):
		SaveGame()

	var file = FileAccess.open("user://save.json", FileAccess.READ)

	var json_text = file.get_as_text()
	file.close()

	var save_data = JSON.parse_string(json_text)

	if save_data == null:
		SaveGame()

	particlesmultiply = save_data.get("PMultiply", 1)# po: PMultiply, ustawia się wartość domyślną jak coś
