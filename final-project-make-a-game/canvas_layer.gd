extends CanvasLayer

@onready var hearts: Array[TextureRect] = [
	$hearts/Heart1,
	$hearts/Heart2,
	$hearts/Heart3
]

func update_hearts(current_health: int) -> void:
	for i in range(hearts.size()):
		hearts[i].visible = i < current_health
