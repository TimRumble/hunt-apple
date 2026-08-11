extends Area2D

signal collected

func _on_body_entered(body: Node2D) -> void:
	# عند تلامس اللاعب مع التفاحة
	if body is CharacterBody2D:
		collected.emit()
		queue_free() # حذف التفاحة من المشهد
		
