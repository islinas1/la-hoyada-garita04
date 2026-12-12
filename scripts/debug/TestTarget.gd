extends StaticBody3D

@export var health := 100

@onready var mesh: MeshInstance3D = $MeshInstance3D


func _ready() -> void:
	collision_layer = 1 | 4


func take_damage(amount: int, _point: Vector3, _normal: Vector3) -> void:
	health -= amount
	var mat := StandardMaterial3D.new()
	mat.albedo_color = Color.RED
	mesh.material_override = mat
	await get_tree().create_timer(0.08).timeout
	mesh.material_override = null
	if health <= 0:
		queue_free()
