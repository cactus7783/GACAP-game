extends CharacterBody2D


const SPEED = 300.0
const JUMP_VELOCITY = -400.0

var tween: Tween

var _delta: float

func _ready() -> void:
	movePlayer()

func _process(delta: float) -> void:
	_delta = delta
	pass


func movePlayer():
	while true:
		tween = create_tween()

		tween.tween_property(self, "global_position", get_global_mouse_position(), 7.5 * _delta).set_trans(Tween.TRANS_CUBIC)

		move_and_slide()
		await get_tree().create_timer(0.01).timeout
