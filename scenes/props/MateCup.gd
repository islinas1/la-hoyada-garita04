extends Interactable

## GDD: 2 usos al inicio; cada sorbo reinicia el sopor a cero.

func _ready() -> void:
	super()
	prompt_key = &"UI_DRINK_COCA"


func get_prompt() -> String:
	if GameManager.mate_uses <= 0:
		return tr("UI_MATE_EMPTY")
	return tr("UI_DRINK_COCA") % GameManager.mate_uses


func _on_interact(_by: Node) -> void:
	if GameManager.mate_uses <= 0:
		return
	GameManager.mate_uses -= 1
	get_tree().call_group("drowsiness", "reset")
	get_tree().call_group("dialogue_ui", "show_caption", "CAP_MATE")