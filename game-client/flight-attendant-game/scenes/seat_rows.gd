extends Node3D
class_name SeatRows

const SEAT_SCENE: PackedScene = preload("res://scenes/seat.tscn")
const SEAT_Z_POSITIONS: Array[float] = [-1.6, -0.9, 0.9, 1.6]
const FIRST_ROW_X: float = -4.8
const ROW_COUNT: int = 9
const ROW_SPACING: float = 1.2

func _ready() -> void:
	for row in range(ROW_COUNT):
		var x = FIRST_ROW_X + row * ROW_SPACING
		for z in SEAT_Z_POSITIONS:
			var seat: Node3D = SEAT_SCENE.instantiate()
			seat.position = Vector3(x, 0, z)
			add_child(seat)
