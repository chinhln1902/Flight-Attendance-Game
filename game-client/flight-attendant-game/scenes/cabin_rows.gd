extends Node3D
class_name CabinRows

const SEAT_SCENE: PackedScene = preload("res://scenes/seat.tscn")
const LUGGAGE_BIN_SCENE: PackedScene = preload("res://scenes/luggage_bin.tscn")
const SEAT_Z_POSITIONS: Array[float] = [-1.6, -0.9, 0.9, 1.6]
const LUGGAGE_BIN_Y: float = 2.0
const LUGGAGE_BIN_Z: float = -1.65
const FIRST_SEAT_ROW_X: float = -4.8
const ROW_COUNT: int = 9
const ROW_SPACING: float = 1.2

func _ready() -> void:
	for row in range(ROW_COUNT):
		var x: float = FIRST_SEAT_ROW_X + row * ROW_SPACING
		_add_seat_rows(x)
		_add_luggage_rows(x)

func _add_seat_rows(x: float) -> void:
	for z in SEAT_Z_POSITIONS:
		var seat: Node3D = SEAT_SCENE.instantiate()
		seat.position = Vector3(x, 0, z)
		add_child(seat)
			
			
func _add_luggage_rows(x: float) -> void:
	var luggage: Node3D = LUGGAGE_BIN_SCENE.instantiate()
	luggage.position = Vector3(x, LUGGAGE_BIN_Y, LUGGAGE_BIN_Z)	
	add_child(luggage)
