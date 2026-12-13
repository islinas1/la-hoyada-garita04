class_name Radio
extends Interactable

## Radio AM del escritorio. Cada [E] gira el dial: estática -> AM 820 -> AM 1140 -> estática.
## Las transmisiones de Sonia quedan en espera hasta que el jugador sintoniza AM 820.

signal broadcast_finished(key: String)

const FREQS: Array[int] = [0, 820, 1140]   # 0 = estática

var _index := 0
var _pending := ""
var _playing := false


func _ready() -> void:
	super()
	add_to_group("radio")


func get_prompt() -> String:
	var freq: int = FREQS[_index]
	var label := tr("RADIO_STATIC") if freq == 0 else "AM %d" % freq
	return tr("UI_TUNE_RADIO") % label


func _on_interact(_by: Node) -> void:
	set_frequency_index((_index + 1) % FREQS.size())


func set_frequency_index(index: int) -> void:
	_index = index
	match FREQS[_index]:
		0:
			_caption("CAP_RADIO_STATIC")
		820:
			if _pending != "" and not _playing:
				_play()
			elif not _playing:
				_caption("CAP_RADIO_820_IDLE")
		1140:
			_caption("CAP_RADIO_1140")


## La usa NightDirector: deja una transmisión esperando en AM 820.
func queue_broadcast(key: String) -> void:
	_pending = key
	if FREQS[_index] == 820 and not _playing:
		_play()


func _play() -> void:
	_playing = true
	var key := _pending
	_pending = ""
	var ui := get_tree().get_first_node_in_group("dialogue_ui")
	ui.show_line("SPK_SONIA", key)
	while true:
		var done: String = await ui.line_finished
		if done == key:
			break
	_playing = false
	broadcast_finished.emit(key)


func _caption(key: String) -> void:
	get_tree().call_group("dialogue_ui", "show_caption", key)