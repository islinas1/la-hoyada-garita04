class_name Interactable
extends StaticBody3D

signal interacted(by: Node)

## Clave del CSV de localización; el texto ya incluye "[E]".
@export var prompt_key: StringName = &"UI_INTERACT"
@export var enabled: bool = true


func _ready() -> void:
	collision_layer = 1 | 2   # bloquea al jugador + detectable por el rayo


func get_prompt() -> String:
	return tr(prompt_key)


func interact(by: Node) -> void:
	if not enabled:
		return
	interacted.emit(by)
	_on_interact(by)


func _on_interact(_by: Node) -> void:
	pass
