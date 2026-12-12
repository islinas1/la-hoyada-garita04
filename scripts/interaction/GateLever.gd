class_name GateLever
extends Interactable

@export var gate: AnimatableBody3D
@export var open_offset := Vector3(0.0, 2.2, 0.0)
@export var duration := 1.6

var _closed_position: Vector3
var _tween: Tween


func _ready() -> void:
	super()
	prompt_key = &"PANEL_GATE_OPEN"
	if gate:
		_closed_position = gate.position


func _on_interact(_by: Node) -> void:
	if gate == null:
		push_warning("GateLever sin compuerta asignada")
		return

	GameManager.gate_open = not GameManager.gate_open
	prompt_key = &"PANEL_GATE_CLOSE" if GameManager.gate_open else &"PANEL_GATE_OPEN"

	var target := _closed_position + open_offset if GameManager.gate_open else _closed_position
	if _tween:
		_tween.kill()
	_tween = create_tween()
	_tween.set_process_mode(Tween.TWEEN_PROCESS_PHYSICS)
	_tween.set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	_tween.tween_property(gate, "position", target, duration)
