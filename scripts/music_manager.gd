extends Node

var player := AudioStreamPlayer.new()

func _ready() -> void:
	player.stream = preload("res://assets/music.ogg")
	player.process_mode = Node.PROCESS_MODE_ALWAYS
	add_child(player)
	player.finished.connect(player.play)
	player.play()
