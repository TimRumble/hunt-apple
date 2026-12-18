extends Area2D

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D


signal player_died(body: Node2D)

const SPEED = 100.0
var direction = -1.0

func _process(delta: float) -> void:
	position.x += direction * SPEED * delta

# المؤقت لدوران الحلزون في الاتجاه المعاكس
func _on_timer_timeout() -> void:
	direction *= -1
	animated_sprite_2d.flip_h = !animated_sprite_2d.flip_h

# عند دخول أي جسم لمنطقة الحلزون
func _on_body_entered(body: Node2D) -> void:
	# نتحقق أن الجسم هو اللاعب فقط
	if body is CharacterBody2D:
		player_died.emit(body)
		if body.has_method("die"):
			body.die()
