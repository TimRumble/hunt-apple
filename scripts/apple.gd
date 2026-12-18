extends Area2D
@onready var audio_stream_player_2d: AudioStreamPlayer2D = $AudioStreamPlayer2D

signal collected
var is_collected := false

func _on_body_entered(body: Node2D) -> void:
	# عند تلامس اللاعب مع التفاحة
	if body is CharacterBody2D and not is_collected:
		is_collected = true
		collected.emit()
		audio_stream_player_2d.reparent(get_parent(), true)
		audio_stream_player_2d.play()
		audio_stream_player_2d.finished.connect(audio_stream_player_2d.queue_free)
		queue_free() # حذف التفاحة من المشهد
