extends Node

@export var night_number := 1
@export var title_key := "MSG_NIGHT1_TITLE"
@export var intro_radio_key := "RADIO_N1_INTRO"
@export var intro_wait := 18.0
@export var end_key := "MSG_NIGHT1_END"
@export var visitor_files := PackedStringArray([
	"res://data/visitors/ramiro.tres",
	"res://data/visitors/anselmo.tres",
])
@export var visitor_scene: PackedScene = preload("res://scenes/npcs/VisitorBase.tscn")
@export var delay_between_visitors := 8.0


func _ready() -> void:
	GameManager.begin_night(night_number)
	GameManager.player_died.connect(_on_player_died)
	_run.call_deferred()


func _run() -> void:
	get_tree().call_group("dialogue_ui", "show_center", title_key, 4.0)
	await _wait(4.5)
	get_tree().call_group("dialogue_ui", "show_line", "SPK_SONIA", intro_radio_key)
	await _wait(intro_wait)

	for path in visitor_files:
		if GameManager.is_dead:
			return
		var data := load(path) as VisitorData
		if data == null:
			push_error("NightDirector: no se pudo cargar %s" % path)
			continue
		var visitor := visitor_scene.instantiate() as Visitor
		visitor.data = data
		get_parent().add_child(visitor)
		await visitor.resolved
		await _wait(delay_between_visitors)

	if not GameManager.is_dead:
		get_tree().call_group("dialogue_ui", "show_center", end_key, 0.0)


func _wait(seconds: float) -> Signal:
	return get_tree().create_timer(seconds, false).timeout


func _on_player_died(reason_key: StringName) -> void:
	get_tree().call_group("dialogue_ui", "show_center", String(reason_key), 0.0)
	await _wait(3.0)
	GameManager.restart_night()