extends Node

signal ammo_changed(cylinder: int, reserve: int)
signal health_changed(value: int)
signal flag_changed(flag: StringName, value: bool)

const CYLINDER_SIZE := 6
const START_RESERVE := 6   #cantidad de balas
const MAX_HEALTH := 100

var night: int = 1
var gate_open := false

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


var flags: Dictionary = {}

var _night_snapshot: Dictionary = {}


func _ready() -> void:
	_register_input_actions()
	TranslationServer.set_locale("es")


# municion

func add_ammo(amount: int) -> void:
	reserve_ammo += amount


## balas tomadas
func take_ammo(amount: int) -> int:
	var taken: int = mini(amount, reserve_ammo)
	reserve_ammo -= taken
	return taken


# flags

func set_flag(flag: StringName, value: bool = true) -> void:
	flags[flag] = value
	flag_changed.emit(flag, value)


func has_flag(flag: StringName) -> bool:
	return flags.get(flag, false)


# noches

## reinicio de noche
func begin_night(n: int) -> void:
	night = n
	_night_snapshot = {
		"cylinder": cylinder_ammo,
		"reserve": reserve_ammo,
		"health": health,
		"flags": flags.duplicate(),
	}


##morir en las Noches 1 y 2 reinicia la noche con el estado del inicio.
func restart_night() -> void:
	if _night_snapshot.is_empty():
		return
	flags = _night_snapshot["flags"].duplicate()
	health = _night_snapshot["health"]
	reserve_ammo = _night_snapshot["reserve"]
	cylinder_ammo = _night_snapshot["cylinder"]
	gate_open = false
	get_tree().reload_current_scene()


# controles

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
