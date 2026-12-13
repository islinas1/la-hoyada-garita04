extends Node

signal ammo_changed(cylinder: int, reserve: int)
signal health_changed(value: int)
signal battery_changed(value: float)
signal mate_changed(uses: int)
signal gate_changed(open: bool)
signal flag_changed(flag: StringName, value: bool)
signal player_died(reason_key: StringName)

const CYLINDER_SIZE := 6
const START_RESERVE := 6
const MAX_HEALTH := 100
const MAX_BATTERY := 100.0
const START_MATE := 2

var night: int = 1
var is_dead := false
var is_retry := false   ## true después de morir: la noche se reintenta en modo rápido

var gate_open := false:
	set(v):
		if v == gate_open:
			return
		gate_open = v
		gate_changed.emit(gate_open)

var cylinder_ammo: int = CYLINDER_SIZE:
	set(v):
		cylinder_ammo = clampi(v, 0, CYLINDER_SIZE)
		ammo_changed.emit(cylinder_ammo, reserve_ammo)

var reserve_ammo: int = START_RESERVE:
	set(v):
		reserve_ammo = maxi(v, 0)
		ammo_changed.emit(cylinder_ammo, reserve_ammo)

var health: int = MAX_HEALTH:
	set(v):
		health = clampi(v, 0, MAX_HEALTH)
		health_changed.emit(health)

var battery: float = MAX_BATTERY:
	set(v):
		battery = clampf(v, 0.0, MAX_BATTERY)
		battery_changed.emit(battery)

var mate_uses: int = START_MATE:
	set(v):
		mate_uses = maxi(v, 0)
		mate_changed.emit(mate_uses)

var flags: Dictionary = {}
var _night_snapshot: Dictionary = {}


func _ready() -> void:
	_register_input_actions()
	TranslationServer.set_locale("es")


# --- Recursos ----------------------------------------------------------------

func add_ammo(amount: int) -> void:
	reserve_ammo += amount


func take_ammo(amount: int) -> int:
	var taken: int = mini(amount, reserve_ammo)
	reserve_ammo -= taken
	return taken


# --- Flags -------------------------------------------------------------------

func set_flag(flag: StringName, value: bool = true) -> void:
	flags[flag] = value
	flag_changed.emit(flag, value)


func has_flag(flag: StringName) -> bool:
	return flags.get(flag, false)


# --- Muerte y noches ---------------------------------------------------------

func kill_player(reason_key: StringName) -> void:
	if is_dead:
		return
	is_dead = true
	player_died.emit(reason_key)


func begin_night(n: int) -> void:
	night = n
	_night_snapshot = {
		"cylinder": cylinder_ammo,
		"reserve": reserve_ammo,
		"health": health,
		"battery": battery,
		"mate": mate_uses,
		"flags": flags.duplicate(),
	}


## GDD: morir en las Noches 1 y 2 reinicia la noche con el estado del inicio.
func restart_night() -> void:
	if _night_snapshot.is_empty():
		return
	flags = _night_snapshot["flags"].duplicate()
	health = _night_snapshot["health"]
	battery = _night_snapshot["battery"]
	mate_uses = _night_snapshot["mate"]
	reserve_ammo = _night_snapshot["reserve"]
	cylinder_ammo = _night_snapshot["cylinder"]
	gate_open = false
	is_dead = false
	is_retry = true
	get_tree().reload_current_scene()


# --- Controles ---------------------------------------------------------------

func _register_input_actions() -> void:
	var keys := {
		"move_forward": KEY_W,
		"move_back": KEY_S,
		"move_left": KEY_A,
		"move_right": KEY_D,
		"interact": KEY_E,
		"reload": KEY_R,
		"flashlight": KEY_F,
		"dialogue_1": KEY_1,
		"dialogue_2": KEY_2,
		"dialogue_3": KEY_3,
		"dialogue_reject": KEY_4,
		"skip_line": KEY_SPACE,
	}
	for action in keys:
		if not InputMap.has_action(action):
			InputMap.add_action(action)
			var ev := InputEventKey.new()
			ev.physical_keycode = keys[action]
			InputMap.action_add_event(action, ev)

	var mouse := {"fire": MOUSE_BUTTON_LEFT, "aim": MOUSE_BUTTON_RIGHT}
	for action in mouse:
		if not InputMap.has_action(action):
			InputMap.add_action(action)
			var mev := InputEventMouseButton.new()
			mev.button_index = mouse[action]
			InputMap.action_add_event(action, mev)
