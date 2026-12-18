extends CanvasLayer

@onready var heart_container = $HBoxContainer

#heart update func
func update_hearts(current_health: int):
	var hearts = heart_container.get_children()
	for i in range(hearts.size()):
		# Hide the heart if the index is greater than or equal to the current health
		hearts[i].visible = i < current_health