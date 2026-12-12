extends CanvasLayer

@export var player: Player

@onready var ammo_label: Label = $AmmoLabel
@onready var prompt_label: Label = $PromptLabel
@onready var status_label: Label = $StatusLabel
@onready var battery_label: Label = $BatteryLabel


func _ready() -> void:
	prompt_label.text = ""
	status_label.text = ""

	GameManager.ammo_changed.connect(_on_ammo_changed)
	GameManager.battery_changed.connect(_on_battery_changed)
	_on_ammo_changed(GameManager.cylinder_ammo, GameManager.reserve_ammo)
	_on_battery_changed(GameManager.battery)

	if player == null:
		player = get_tree().current_scene.find_child("Player", true, false) as Player
	if player == null:
		push_error("HUD: no se encontró el nodo Player. Asígnalo en el Inspector (propiedad Player).")
		return

	player.prompt_changed.connect(func(t: String): prompt_label.text = t)
	player.revolver.reload_started.connect(func(): status_label.text = tr("HUD_RELOADING"))
	player.revolver.reload_finished.connect(func(): status_label.text = "")


func _on_ammo_changed(cylinder: int, reserve: int) -> void:
	ammo_label.text = "%d/%d | %d" % [cylinder, GameManager.CYLINDER_SIZE, reserve]


func _on_battery_changed(value: float) -> void:
	battery_label.text = tr("HUD_UV") % int(value)
