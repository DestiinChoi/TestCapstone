extends Camera2D

@export var decay: float = 0.8
@export var max_offset: Vector2 = Vector2(12, 8) 
@export var max_roll: float = 0.05

var trauma: float = 0.0
var trauma_power: int = 2
var noise_y: float = 0.0

@onready var noise := FastNoiseLite.new()

func _ready() -> void:
	randomize()
	noise.seed = randi()
	noise.noise_type = FastNoiseLite.TYPE_PERLIN
	noise.frequency = 0.5

func _process(delta: float) -> void:
	if trauma > 0.0:
		trauma = max(trauma - decay * delta, 0.0)
		_apply_shake(delta)
	else:
		offset = Vector2.ZERO
		rotation = 0.0

func _apply_shake(delta: float) -> void:
	var amount: float = pow(trauma, trauma_power)
	noise_y += delta * 50.0
	
	# Use fixed small coordinates (1.0, 2.0, 3.0) instead of multiplying noise.seed
	rotation = max_roll * amount * noise.get_noise_2d(1.0, noise_y)
	offset.x = max_offset.x * amount * noise.get_noise_2d(2.0, noise_y)
	offset.y = max_offset.y * amount * noise.get_noise_2d(3.0, noise_y)

func shake(
	amount: float, 
	custom_decay: float = 0.8, 
	custom_frequency: float = 0.5, 
	custom_max_offset: Vector2 = Vector2(12, 8), 
	custom_max_roll: float = 0.05
) -> void:
	decay = custom_decay
	noise.frequency = custom_frequency
	max_offset = custom_max_offset
	max_roll = custom_max_roll
	trauma = min(trauma + amount, 1.0)
