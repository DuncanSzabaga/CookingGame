extends RigidBody3D
class_name Can

enum CAN_TYPES {
	RED,
	GREEN,
	BLUE,
	YELLOW
}

@export var can_type: CAN_TYPES = CAN_TYPES.RED

var can_mesh_array = [
	preload("uid://bytkkfwk3rrb3"),
	preload("uid://fftib1mcs8fr"),
	preload("uid://dbe2oh2oddgbe"),
	preload("uid://bl1ecumyvokg0")
]

func _ready() -> void:
	$CanMesh.mesh = can_mesh_array[can_type]
	
func update_can():
	$CanMesh.mesh = can_mesh_array[can_type]
