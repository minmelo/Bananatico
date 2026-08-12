extends AnimatedSprite2D

class_name PlayerAnimatedSprite

func trigger_animation (velocity: Vector2, direction: int):
	if direction != 0:
		flip_h = direction < 0
	if not get_parent().is_on_floor():
		play("jump")

	else:
		play("idle")
