extends Node2D

@onready var label: Label = $CanvasLayer/Panel/Label
var score: int = 0

func _ready() -> void:
	update_score_ui()
	_setup_level()

func _setup_level() -> void:
	# 1. ربط إشارات كل التفاح
	var apple_node = $level.get_node_or_null("apple")
	if apple_node:
		for apple in apple_node.get_children():
			if apple.has_signal("collected"):
				if not apple.collected.is_connected(inc_score):
					apple.collected.connect(inc_score)

	# 2. ربط إشارات كل الأعداء (الحلزون)
	var enemies_node = $level.get_node_or_null("enemies")
	if enemies_node:
		for enemy in enemies_node.get_children():
			if enemy.has_signal("player_died"):
				if not enemy.player_died.is_connected(_on_player_died):
					enemy.player_died.connect(_on_player_died)

# عند موت اللاعب
func _on_player_died(body: Node2D) -> void:
	if body and body.has_method("die"):
		body.die()

# زيادة النتيجة
func inc_score() -> void:
	score += 1
	update_score_ui()

# تحديث نص الـ Label
func update_score_ui() -> void:
	if label:
		label.text = "SCORE: %d" % score
