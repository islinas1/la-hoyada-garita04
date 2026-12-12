class_name Visitor
extends CharacterBody3D

## Emite cuando el jugador decide (abrir, rechazar, disparar) o cuando un impostor es repelido.
signal resolved(visitor: Visitor, outcome: StringName)

enum State { ARRIVING, WAITING, LEAVING, ATTACKING, DONE }

const SPAWN_POINT := Vector3(0.5, 0.0, -11.0)
const WINDOW_POINT := Vector3(0.5, 0.0, -2.7)
const GATE_OUTSIDE := Vector3(-1.2, 0.0, -2.8)
const GATE_INSIDE := Vector3(-1.2, 0.0, -1.2)

@export var data: VisitorData

@onready var body_mesh: MeshInstance3D = $Body
@onready var hands: Node3D = $Hands
@onready var uv_mask: MeshInstance3D = $Hands/UvMask

var state: State = State.ARRIVING
var health: int = 34

var _path: Array[Vector3] = []
var _speed_multiplier := 1.0
var _ghost := false
var _resolved := false
var _uv_reacted := false
var _drowsing := false
var _player: Node3D
var _gravity: float = ProjectSettings.get_setting("physics/3d/default_gravity")


func _ready() -> void:
	collision_layer = 4   # capa 3: Enemigos (la bala la detecta)
	collision_mask = 1
	add_to_group("uv_targets")
	health = data.max_health

	var mat := StandardMaterial3D.new()
	mat.albedo_color = data.body_color
	body_mesh.material_override = mat
	uv_mask.visible = false

	global_position = SPAWN_POINT
	_path = [WINDOW_POINT]
	_caption(data.arrival_caption_key)
	GameManager.gate_changed.connect(_on_gate_changed)


func _exit_tree() -> void:
	_set_drowsing(false)


func _physics_process(delta: float) -> void:
	if GameManager.is_dead or state == State.DONE:
		return
	if _ghost or is_on_floor():
		velocity.y = 0.0
	else:
		velocity.y -= _gravity * delta

	if state == State.WAITING:
		velocity.x = 0.0
		velocity.z = 0.0
	else:
		_follow_path()
	move_and_slide()


# --- Movimiento --------------------------------------------------------------

func _follow_path() -> void:
	var target: Vector3
	if not _path.is_empty():
		target = _path[0]
	elif state == State.ATTACKING:
		target = _player_position()
	else:
		_on_path_finished()
		return

	var to := target - global_position
	to.y = 0.0
	var dist := to.length()

	if not _path.is_empty() and dist < 0.15:
		_path.pop_front()
		return
	if state == State.ATTACKING and _path.is_empty() and dist < 1.0:
		state = State.DONE
		GameManager.kill_player(&"MSG_DEATH_ATTACK")
		return

	var dir := to / maxf(dist, 0.001)
	velocity.x = dir.x * data.walk_speed * _speed_multiplier
	velocity.z = dir.z * data.walk_speed * _speed_multiplier


func _on_path_finished() -> void:
	match state:
		State.ARRIVING:
			state = State.WAITING
			velocity = Vector3.ZERO
			_caption(data.arrived_caption_key)
			_say(data.opening_key)
			if data.induces_drowsiness:
				_set_drowsing(true)
			get_tree().call_group("dialogue_ui", "set_visitor", self)
		State.LEAVING:
			state = State.DONE
			queue_free()


func _player_position() -> Vector3:
	if _player == null:
		_player = get_tree().current_scene.find_child("Player", true, false) as Node3D
	return _player.global_position if _player else global_position


# --- Interrogatorio ----------------------------------------------------------

func ask(index: int) -> void:
	if state != State.WAITING or index < 0 or index >= data.answer_keys.size():
		return
	_say(data.answer_keys[index])
	if index < data.answer_caption_keys.size():
		_caption(data.answer_caption_keys[index])
	if index == data.document_on_question:
		get_tree().call_group("dialogue_ui", "show_document", data.document_key)
	if index == data.reveals_lie_on_question:
		_flag("descubierto")
	if index == data.show_hands_on_question:
		hands.position.y = 1.5   # levanta las manos frente a la ventanilla


## La llama la linterna UV cada frame mientras está encendida.
func set_uv_exposed(lit: bool) -> void:
	var active := state == State.WAITING or state == State.ATTACKING
	uv_mask.visible = lit and active and data.uv_glows
	if lit and state == State.WAITING and not _uv_reacted:
		_uv_reacted = true
		_say(data.uv_reaction_key)
		if data.uv_glows:
			_flag("descubierto")


# --- Decisiones --------------------------------------------------------------

func reject() -> void:
	if state != State.WAITING:
		return
	_say(data.reject_key)
	_flag("rechazado")
	_finish(&"rejected")
	_leave([SPAWN_POINT])


func _on_gate_changed(open: bool) -> void:
	if not open or state != State.WAITING:
		return
	_say(data.open_key)

	if data.is_impostor:
		_flag("entro")
		_set_drowsing(false)
		get_tree().call_group("dialogue_ui", "clear_visitor", self)
		state = State.ATTACKING
		_path = [GATE_OUTSIDE, GATE_INSIDE]
		return

	_flag("salvado")
	GameManager.add_ammo(data.reward_ammo)
	GameManager.battery += data.reward_battery
	GameManager.mate_uses += data.reward_mate
	_caption(data.reward_caption_key)
	_finish(&"opened")
	_leave([GATE_OUTSIDE, SPAWN_POINT])


func take_damage(amount: int, _point: Vector3, _normal: Vector3) -> void:
	if state == State.DONE:
		return

	# Humano: un disparo lo mata. GDD: activa la ruta al Final C.
	if not data.is_impostor:
		health -= amount
		if health <= 0:
			_flag("disparado")
			GameManager.set_flag(&"disparo_inocente")
			get_tree().call_group("dialogue_ui", "show_line", "SPK_SONIA", data.shot_radio_key)
			_finish(&"shot")
			state = State.DONE
			queue_free()
		return

	# Impostor dentro de la garita: hay que bajarle la vida (2 disparos).
	if state == State.ATTACKING:
		health -= amount
		if health > 0:
			return

		# Impostor en la ventanilla o derrotado: huye herido al barranco.
	var was_inside := state == State.ATTACKING
	_flag("descubierto")
	_caption("CAP_FLEE")
	_finish(&"repelled")
	_speed_multiplier = 2.5
	_ghost = true
	collision_layer = 0
	collision_mask = 0
	if was_inside:
		_leave([GATE_OUTSIDE, SPAWN_POINT])
	else:
		_leave([SPAWN_POINT])

# --- Utilidades --------------------------------------------------------------

func _leave(points: Array) -> void:
	_set_drowsing(false)
	state = State.LEAVING
	_path.assign(points)


func _finish(outcome: StringName) -> void:
	if _resolved:
		return
	_resolved = true
	get_tree().call_group("dialogue_ui", "clear_visitor", self)
	resolved.emit(self, outcome)


func _set_drowsing(on: bool) -> void:
	if on == _drowsing:
		return
	_drowsing = on
	get_tree().call_group("drowsiness", "set_source_active", on)


func _flag(suffix: String) -> void:
	GameManager.set_flag(StringName("%s_%s" % [data.id, suffix]))


func _say(key: String) -> void:
	if key.is_empty():
		return
	get_tree().call_group("dialogue_ui", "show_line", data.speaker_key, key)


func _caption(key: String) -> void:
	if key.is_empty():
		return
	get_tree().call_group("dialogue_ui", "show_caption", key)