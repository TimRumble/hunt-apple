extends Area2D

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@export var bounce_force := -1200.0
var reset_timer: Timer

func _ready() -> void:
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)
	animated_sprite_2d.play("not")
	animated_sprite_2d.stop()

	reset_timer = Timer.new()
	reset_timer.one_shot = true
	reset_timer.wait_time = 2.0
	reset_timer.timeout.connect(_on_reset_timer_timeout)
	add_child(reset_timer)

func _on_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D and body.has_method("bounce"):
		body.bounce(bounce_force)
		animated_sprite_2d.play("bounce")
		reset_timer.start()

func _on_body_exited(body: Node2D) -> void:
	if body is CharacterBody2D:
		reset_timer.start()

func _on_reset_timer_timeout() -> void:
	if get_overlapping_bodies().is_empty():
		animated_sprite_2d.play("not")
		animated_sprite_2d.stop()