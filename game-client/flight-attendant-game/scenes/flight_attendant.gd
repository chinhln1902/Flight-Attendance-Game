extends CharacterBody3D
class_name FlightAttendant
const CHARACTER_SPEED: float = 3.0

func _ready() -> void:
	_say_hi("Chinh")
	
	
func _say_hi(passenger_name: String) -> void:
	print("Welcome aboard, ", passenger_name, "!")


func _physics_process(_delta: float) -> void:
	#Input.get_vector return the dectected keys in pair such as : left - (-1, 0); right - (1, 0); up - (0, -1); down - (0, 1).
	#If two keys are hold together, left and up for example. Then it return (-0.7, -0.7), 0.7 because walk diagonally faster than straight so Godot reduce both values to 0.7 to make the chracter walk same speed as straight
	var input_direction: Vector2 = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	
	velocity.x = input_direction.x * CHARACTER_SPEED
	#velocity.y will make the character fly up and down
	#velocity.y = input_direction.y
	velocity.z = input_direction.y * CHARACTER_SPEED
	move_and_slide()
