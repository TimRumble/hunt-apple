extends CharacterBody2D

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D

const SPEED = 300.0
const JUMP_VELOCITY = -850.0
var alive: bool = true

func _physics_process(delta: float) -> void:
	# إذا كان اللاعب ميتاً، توقف عن معالجة الحركة والأنيميشن تماماً
	if not alive:
		return

	# 1. تطبيق الجاذبية
	if not is_on_floor():
		velocity += get_gravity() * delta

	# 2. القفز
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# 3. الحركة الأفقیة
	var direction := Input.get_axis("ui_left", "ui_right")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	# 4. تطبيق الحركة
	move_and_slide()

	# 5. اتجاه الوجه (Flip)
	if direction == 1:
		animated_sprite_2d.flip_h = false
	elif direction == -1:
		animated_sprite_2d.flip_h = true

	# 6. تحديث الأنيميشن
	update_animation()

func update_animation() -> void:
	if not is_on_floor():
		animated_sprite_2d.animation = "jump"
	elif abs(velocity.x) > 10:
		animated_sprite_2d.animation = "running"
	else:
		animated_sprite_2d.animation = "idle"

func bounce(upward_speed: float) -> void:
	if alive:
		velocity.y = upward_speed

func take_damage(_damage: int = 1) -> void:
	die()

# دالة الموت
		
func die() -> void:
	if not alive:
		return
		
	alive = false
	velocity = Vector2.ZERO
	animated_sprite_2d.play("hitting")
	
	# الانتظار لمدة ثانية واحدة ثم إعادة تحميل المشهد الحالي
	await get_tree().create_timer(1.0).timeout
	get_tree().reload_current_scene()
	
