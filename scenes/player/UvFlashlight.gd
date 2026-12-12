class_name UvFlashlight
extends SpotLight3D

@export var drain_per_second := 4.0  ## gasto de la linterna 4%
@export var max_distance := 6.0

var is_on := false

func _ready() -> void:
	visible = false
	light_color = Color(0.55, 0.2, 1.0)
	light_energy = 4.0
	spot_range = max_distance
	spot_angle = 18.0

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("flashlight") and not GameManager.is_dead:
		toggle()

func toggle() -> void:
	if not is_on and GameManager.battery <= 0.0:
		return
	is_on = not is_on
	visible = is_on
	if not is_on:
		_clear_targets()
	
func _physics_process(delta: float) -> void:
	if not is_on:
		return
	GameManager.battery -= drain_per_second * delta
	if GameManager.battery <= 0.0:
		toggle()
		return
	
	var forward := -global_transform.basis.z
	var cos_limit := cos(deg_to_rad(spot_angle))
	for node in get_tree().get_nodes_in_group("uv_targets"):
		var visitor := node as Visitor
		if visitor == null:
			continue
		var to := visitor.hands.global_position - global_position
		var dist := to.length()
		var lit := dist > 0.01 and dist <= max_distance and forward.dot(to / dist) >= cos_limit
		visitor.set_uv_exposed(lit)
 
func _clear_targets() -> void:
	for node in get_tree().get_nodes_in_group("uv_targets"):
		var visitor := node as Visitor
		if visitor:
			visitor.set_uv_exposed(false)