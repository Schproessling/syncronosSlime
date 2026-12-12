extends PointLight2D

@export var min_energy := 1.1
@export var max_energy := 1.5
@export var flicker_speed := 1.2
@export var scale_jitter := 0.06

var noise := FastNoiseLite.new()
var time := 0.0
var base_scale := 1.0

func _ready() -> void:
	noise.noise_type = FastNoiseLite.TYPE_SIMPLEX
	noise.frequency = 1.5
	base_scale = texture_scale

func _process(delta: float) -> void:
	time += delta * flicker_speed
	var n := (noise.get_noise_1d(time) + 1.0) * 0.5
	energy = lerp(min_energy, max_energy, n)
	texture_scale = base_scale + (n - 0.5) * 2.0 * scale_jitter
