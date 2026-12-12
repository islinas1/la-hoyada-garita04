class_name Player
extends CharacterBody3D

signal prompt_changed(text: String)

@export var walk_speed := 2.6
@export var acceleration := 12.0
@export var mouse_sensitivity := 0.0025
@export var interact_distance := 2.0
@export var recoil_kick_deg := 3.5

@onready var head: Node3D = $Head
@onready var camera: Camera3D = $Head/Camera3D
@onready var interact_ray: RayCast3D = $Head/Camera3D/InteractRay
@onready var revolver: Revolver = $Head/Camera3D/Revolver

## Solo cutscenes y pantallas de muerte. El diálogo NO lo usa (GDD: diálogo no bloqueante).
var input_locked := false

var _gravity: float = ProjectSettings.get_setting("physics/3d/default_gravity")
var _target: Interactable
var _last_prompt := ""


func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	camera.cull_mask = (1 << 0) | (1 << 9)   # capa 1 (todo) + capa 10 (solo jugador)
	interact_ray.target_position = Vector3(0, 0, -interact_distance)
	interact_ray.collision_mask = 1 | 2
	interact_ray.add_exception(self)
	revolver.fired.connect(_on_revolver_fired)


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel"):
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE \
			if Input.mouse_mode == Input.MOUSE_MODE_CAPTURED else Input.MOUSE_MODE_CAPTURED
		return

	if input_locked or Input.mouse_mode != Input.MOUSE_MODE_CAPTURED:
		return

	if event is InputEventMouseMotion:
		rotate_y(-event.relative.x * mouse_sensitivity)
		head.rotate_x(-event.relative.y * mouse_sensitivity)
		head.rotation.x = clampf(head.rotation.x, deg_to_rad(-80), deg_to_rad(80))
	elif event.is_action_pressed("interact") and _target:
		_target.interact(self)
	elif event.is_action_pressed("fire"):
		revolver.try_fire()
	elif event.is_action_pressed("reload"):
		revolver.start_reload()


func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity.y -= _gravity * delta

	var input_dir := Vector2.ZERO
	if not input_locked:
		input_dir = Input.get_vector("move_left", "move_right", "move_forward", "move_back")

	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	velocity.x = move_toward(velocity.x, direction.x * walk_speed, acceleration * delta)
	velocity.z = move_toward(velocity.z, direction.z * walk_speed, acceleration * delta)
	move_and_slide()

	_update_interaction()


func _update_interaction() -> void:
	var found: Interactable = null
	if interact_ray.is_colliding():
		var collider := interact_ray.get_collider()
		if collider is Interactable and collider.enabled:
			found = collider
	_target = found

	var text := found.get_prompt() if found else ""
	if text != _last_prompt:
		_last_prompt = text
		prompt_changed.emit(text)


func _on_revolver_fired() -> void:
	head.rotation.x = clampf(head.rotation.x + deg_to_rad(recoil_kick_deg), deg_to_rad(-80), deg_to_rad(80))
