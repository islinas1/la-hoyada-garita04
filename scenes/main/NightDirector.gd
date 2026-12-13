extends Node

## Ejecuta los pasos de una NightData en orden. Avanza con señales, no con esperas fijas.

@export var night: NightData = preload("res://data/nights/night_1.tres")
@export var visitor_scene: PackedScene = preload("res://scenes/npcs/VisitorBase.tscn")

var _radio: Radio


func _ready() -> void:
	GameManager.begin_night(night.night_number)
	GameManager.player_died.connect(_on_player_died)
	_run.call_deferred()


func _run() -> void:
	_radio = get_tree().get_first_node_in_group("radio") as Radio
	for step in night.steps:
		if GameManager.is_dead:
			return
		await _execute(step)


func _execute(step: String) -> void:
	var parts := step.split(":", true, 1)
	var command := parts[0]
	var arg := parts[1] if parts.size() > 1 else ""

	match command:
		"title":
			var seconds := 1.5 if GameManager.is_retry else 4.0
			_ui_call("show_center", [night.title_key, seconds])
			await _wait(seconds + 0.5)
		"radio":
			await _radio_step(arg)
		"visitor":
			await _visitor_step(arg)
		"wait":
			await _wait(float(arg))
		"end":
			GameManager.is_retry = false
			_ui_call("show_center", [night.end_key, 0.0])
		_:
			push_warning("NightDirector: paso desconocido '%s'" % step)


func _radio_step(key: String) -> void:
	if _radio == null:
		push_error("NightDirector: no hay ninguna Radio en la escena (grupo 'radio').")
		return
	_radio.queue_broadcast(key)
	if GameManager.is_retry:
		_radio.set_frequency_index(1)   # reintento rápido: ya sintonizada en AM 820
	else:
		_ui_call("show_caption", ["CAP_RADIO_HINT"])
	await _radio.broadcast_finished


func _visitor_step(path: String) -> void:
	var data := load(path) as VisitorData
	if data == null:
		push_error("NightDirector: no se pudo cargar %s" % path)
		return
	var visitor := visitor_scene.instantiate() as Visitor
	visitor.data = data
	get_parent().add_child(visitor)
	await visitor.resolved


func _wait(seconds: float) -> Signal:
	return get_tree().create_timer(seconds, false).timeout


func _ui_call(method: String, args: Array) -> void:
	var ui := get_tree().get_first_node_in_group("dialogue_ui")
	if ui:
		ui.callv(method, args)


func _on_player_died(reason_key: StringName) -> void:
	_ui_call("show_center", [String(reason_key), 0.0])
	await _wait(3.0)
	GameManager.restart_night()