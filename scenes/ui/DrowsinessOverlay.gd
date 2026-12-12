extends CanvasLayer

## GDD: el sopor llega al máximo en 45 s. Al máximo, Mateo se duerme y muere.
@export var seconds_to_sleep := 45.0
@export var recovery_per_second := 0.05

@onready var vignette: ColorRect = $Vignette

var level := 0.0
var _sources := 0


func _ready() -> void:
	add_to_group("drowsiness")
	_apply()


func set_source_active(active: bool) -> void:
	_sources = maxi(0, _sources + (1 if active else -1))


func reset() -> void:
	level = 0.0
	_apply()


func _process(delta: float) -> void:
	if GameManager.is_dead:
		return
	if _sources > 0:
		level = minf(level + delta / seconds_to_sleep, 1.0)
		if level >= 1.0:
			GameManager.kill_player(&"MSG_DEATH_ASLEEP")
	elif level > 0.0:
		level = maxf(level - delta * recovery_per_second, 0.0)
	_apply()


func _apply() -> void:
	(vignette.material as ShaderMaterial).set_shader_parameter("intensity", level)