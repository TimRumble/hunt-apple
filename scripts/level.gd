extends Node2D

const NEXT_SCENE := "res://SCENES/levhel.tscn"

@export var apple_container_path: NodePath = "Node2D2"
var apples_remaining := 0

func _ready() -> void:
	var apple_container := get_node_or_null(apple_container_path)
	if apple_container == null:
		push_error("Level is missing its apple container.")
		return

	for apple in apple_container.get_children():
		if apple.has_signal("collected"):
			apples_remaining += 1
			apple.collected.connect(_on_apple_collected)

func _on_apple_collected() -> void:
	apples_remaining -= 1
	if apples_remaining <= 0:
		call_deferred("_change_to_next_level")

func _change_to_next_level() -> void:
	get_tree().change_scene_to_file(NEXT_SCENE)
