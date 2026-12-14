extends CharacterBody2D


const SPEED = 300.0
const JUMP_VELOCITY = -400.0

var mouse_position = get_global_mouse_position()
var screen_size = get_viewport_rect().size

var tween: Tween

var _delta: float

@onready var particles: CPUParticles2D = $"prticleEffect"

func _ready() -> void:
	particles.amount = Global.deafultPlayerParticles * Global.particlesmultiply
	movePlayer()

func _process(delta: float) -> void:
	mouse_position = get_global_mouse_position()
	screen_size = get_viewport_rect().size

	_delta = delta
	mouse_position.x = clamp(mouse_position.x,0, screen_size.x)
	mouse_position.y = clamp(mouse_position.y,0, screen_size.y)
	if(Global.particlesmultiply == 0):
		particles.emitting = false
	else :
		particles.emitting = true


func _physics_process(delta: float) -> void:
	pass





func movePlayer():
	while true:
		tween = create_tween()

		tween.tween_property(self, "global_position", mouse_position, 7.5 * _delta).set_trans(Tween.TRANS_CUBIC)

		move_and_slide()
		await get_tree().create_timer(0.01).timeout


func _on_area_2d_area_entered(area: Area2D) -> void:
	if(area.is_in_group("Destructable")):
		area.queue_free()
		area.get_parent().get_parent().generateNewEnemy()
		get_parent().enemySpeed += get_parent().accelerationValue
		get_parent().score += 1
	elif(area.is_in_group("Enemy")):
		get_parent().onDefeat()

	pass # Replace with function body.
