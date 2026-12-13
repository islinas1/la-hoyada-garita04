extends CanvasLayer

## Recibe llamadas por el grupo "dialogue_ui". Nunca bloquea la cámara (GDD).

signal line_finished(line_key: String)

@onready var caption_label: Label = $CaptionLabel
@onready var subtitle_label: Label = $SubtitleLabel
@onready var options_label: Label = $OptionsLabel
@onready var document_panel: PanelContainer = $DocumentPanel
@onready var document_label: Label = $DocumentPanel/DocumentLabel
@onready var center_label: Label = $CenterLabel

var _visitor: Visitor
var _asked: Array[bool] = []
var _current_line := ""
var _line_id := 0
var _caption_id := 0
var _doc_id := 0
var _center_id := 0


func _ready() -> void:
	add_to_group("dialogue_ui")
	caption_label.text = ""
	subtitle_label.text = ""
	options_label.text = ""
	center_label.text = ""
	document_panel.visible = false


# --- Visitante actual ----------------------------------------------------------

func set_visitor(v: Visitor) -> void:
	_visitor = v
	_asked.clear()
	for i in v.data.question_keys.size():
		_asked.append(false)
	_refresh_options()


func clear_visitor(v: Visitor) -> void:
	if _visitor == v:
		_visitor = null
		_refresh_options()


func _unhandled_input(event: InputEvent) -> void:
	if GameManager.is_dead:
		return

	if event.is_action_pressed("skip_line") and _current_line != "":
		get_viewport().set_input_as_handled()
		_end_line()
		return

	if _visitor == null:
		return
	for i in _asked.size():
		if event.is_action_pressed("dialogue_%d" % (i + 1)):
			get_viewport().set_input_as_handled()
			_asked[i] = true
			_visitor.ask(i)
			_refresh_options()
			return
	if event.is_action_pressed("dialogue_reject"):
		get_viewport().set_input_as_handled()
		_visitor.reject()


func _refresh_options() -> void:
	if _visitor == null:
		options_label.text = ""
		return
	var lines := PackedStringArray()
	for i in _visitor.data.question_keys.size():
		var mark := "* " if _asked[i] else "  "
		lines.append("%s[%d] %s" % [mark, i + 1, tr(_visitor.data.question_keys[i])])
	lines.append("  [4] %s" % tr("DLG_OPT_REJECT"))
	options_label.text = "\n".join(lines)


# --- Líneas habladas ------------------------------------------------------------

func show_line(speaker_key: String, line_key: String) -> void:
	# Si había una línea sonando, se da por terminada antes de reemplazarla.
	if _current_line != "":
		line_finished.emit(_current_line)
	_current_line = line_key

	var text := tr(line_key)
	subtitle_label.text = "%s: %s" % [tr(speaker_key), text]
	_line_id += 1
	var id := _line_id
	await get_tree().create_timer(2.5 + text.length() * 0.05, false).timeout
	if id == _line_id:
		_end_line()


func skip_line() -> void:
	if _current_line != "":
		_end_line()


func _end_line() -> void:
	subtitle_label.text = ""
	var key := _current_line
	_current_line = ""
	_line_id += 1   # invalida el temporizador pendiente
	if key != "":
		line_finished.emit(key)


# -- Otros textos ---------------------------------------------------------------

func show_caption(key: String) -> void:
	caption_label.text = tr(key)
	_caption_id += 1
	var id := _caption_id
	await get_tree().create_timer(4.0, false).timeout
	if id == _caption_id:
		caption_label.text = ""


func show_document(key: String) -> void:
	document_label.text = tr(key)
	document_panel.visible = true
	_doc_id += 1
	var id := _doc_id
	await get_tree().create_timer(8.0, false).timeout
	if id == _doc_id:
		document_panel.visible = false


## duration <= 0 deja el mensaje fijo en pantalla.
func show_center(key: String, duration: float) -> void:
	center_label.text = tr(key)
	_center_id += 1
	var id := _center_id
	if duration <= 0.0:
		return
	await get_tree().create_timer(duration, false).timeout
	if id == _center_id:
		center_label.text = ""