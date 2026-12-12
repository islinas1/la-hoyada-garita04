class_name VisitorData
extends Resource

@export var id: String = ""                 ## Prefijo de flags: "ramiro" -> ramiro_salvado
@export var speaker_key: String = ""
@export var is_impostor := false

@export_group("Llegada")
@export var arrival_caption_key: String = ""   ## Sonido mientras camina (pasos o tarka)
@export var arrived_caption_key: String = ""   ## Sonido al llegar a la ventanilla
@export var body_color := Color(0.4, 0.3, 0.2)

@export_group("Diálogo")
@export var opening_key: String = ""
@export var question_keys := PackedStringArray()
@export var answer_keys := PackedStringArray()
@export var answer_caption_keys := PackedStringArray()   ## Opcional, mismo índice que las preguntas
@export var show_hands_on_question := -1
@export var document_on_question := -1
@export var document_key: String = ""
@export var reveals_lie_on_question := -1       ## Marca <id>_descubierto

@export_group("Pistas")
@export var uv_glows := false
@export var uv_reaction_key: String = ""
@export var induces_drowsiness := false

@export_group("Desenlaces")
@export var open_key: String = ""
@export var reject_key: String = ""
@export var shot_radio_key: String = ""
@export var reward_ammo := 0
@export var reward_battery := 0.0
@export var reward_mate := 0
@export var reward_caption_key: String = ""

@export_group("Combate")
@export var max_health := 34
@export var walk_speed := 1.8