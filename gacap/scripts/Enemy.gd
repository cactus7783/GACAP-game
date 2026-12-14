extends Node2D

@onready var bottom: Area2D = $"bottom"

@onready var boom: CPUParticles2D = $"boom"

var particleStarted:bool = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	boom.amount = Global.deafultEnemyParticles * Global.particlesmultiply
	pass # Replace with function body.

#e


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:

	global_position.x -= get_parent().enemySpeed * delta

	if(bottom == null && !particleStarted):
		if( not Global.particlesmultiply == 0):
			boom.emitting = true
		particleStarted = true

	if(global_position.x < 0):
		queue_free()
		print("usunięto przeszkode")


