extends Node

var screen_size = Vector2(1920,1080)

@export var enemyScene: PackedScene


@onready var timer: Timer = $EnemySpawnTimer

var enemySpeed: float


func _ready() -> void:
	generateNewEnemy()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	enemySpeed = get_parent().enemySpeed
	pass



func generateNewEnemy():
	var enemy = enemyScene.instantiate()


	enemy.global_position = Vector2(
		screen_size.x + 50,
		randf_range(200.0, 880.0)
	)

	enemy.global_scale.y = 2

	add_child(enemy)




func _on_enemy_spawn_timer_timeout() -> void:
	timer.start()
	generateNewEnemy()
