class_name Revolver
extends Node3D

signal fired
signal dry_fired
signal reload_started
signal reload_finished

@export var damage := 34
@export var fire_cooldown := 0.45
@export var reload_open_time := 0.4
@export var reload_time_per_round := 0.55
@export var max_range := 60.0
@export var weapon_kick_deg := 14.0

@onready var shoot_ray: RayCast3D = $ShootRay

var is_reloading := false
var _cancel_reload := false
var _cooldown := 0.0
var _kick := 0.0


func _ready() -> void:
	shoot_ray.target_position = Vector3(0, 0, -max_range)
	shoot_ray.collision_mask = 1 | 4   # mundo + enemigos (capa 3)
	if owner is CollisionObject3D:
		shoot_ray.add_exception(owner)


func _process(delta: float) -> void:
	_cooldown = maxf(_cooldown - delta, 0.0)
	_kick = lerpf(_kick, 0.0, delta * 10.0)
	rotation.x = deg_to_rad(_kick)


func try_fire() -> void:
	if is_reloading:
		_cancel_reload = true
		return
	if _cooldown > 0.0:
		return
	if GameManager.cylinder_ammo <= 0:
		_cooldown = 0.25
		dry_fired.emit()
		return

	GameManager.cylinder_ammo -= 1
	_cooldown = fire_cooldown
	_kick = weapon_kick_deg
	fired.emit()

	shoot_ray.force_raycast_update()
	if shoot_ray.is_colliding():
		var collider := shoot_ray.get_collider()
		if collider.has_method("take_damage"):
			collider.take_damage(damage, shoot_ray.get_collision_point(), shoot_ray.get_collision_normal())


func start_reload() -> void:
	if is_reloading or GameManager.cylinder_ammo >= GameManager.CYLINDER_SIZE or GameManager.reserve_ammo <= 0:
		return
	is_reloading = true
	_cancel_reload = false
	reload_started.emit()

	await get_tree().create_timer(reload_open_time, false).timeout
	while GameManager.cylinder_ammo < GameManager.CYLINDER_SIZE and not _cancel_reload:
		await get_tree().create_timer(reload_time_per_round, false).timeout
		if _cancel_reload or GameManager.take_ammo(1) == 0:
			break
		GameManager.cylinder_ammo += 1

	is_reloading = false
	reload_finished.emit()
