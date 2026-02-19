extends Camera2D

@export var max_offset: float = 30.0
@export var trauma_decay: float = 1.5
@export var first_shake_decay: float = 0.4 # slower = longer
@export var start_delay: float = 0.2
@export var late_shake_time: float = 90.0 # 1:30 minutes
@export var special_scene: bool = false # Enable this in Main1

var rng := RandomNumberGenerator.new()
var trauma: float = 0.0
var current_decay: float

func _ready():
	rng.randomize()
	current_decay = trauma_decay
	start_shake_sequence()

func start_shake_sequence() -> void:
	if special_scene:
		# Only shake after 15 seconds
		await get_tree().create_timer(15.0).timeout
		add_trauma(rng.randf_range(0.3, 0.8))
	else:
		# FIRST shake (longer)
		await get_tree().create_timer(start_delay).timeout
		current_decay = first_shake_decay
		add_trauma(0.8)

		# Wait until shake ends
		await wait_for_trauma_to_end()

		# Restore normal decay
		current_decay = trauma_decay

		# Late shake at 1:30
		await get_tree().create_timer(late_shake_time).timeout
		add_trauma(rng.randf_range(0.3, 0.8))

func add_trauma(amount: float) -> void:
	trauma = clamp(trauma + amount, 0.0, 1.0)

func _process(delta: float) -> void:
	if trauma > 0.0:
		trauma = max(trauma - current_decay * delta, 0.0)
		apply_trauma()
	else:
		offset = Vector2.ZERO

func apply_trauma() -> void:
	var shake := trauma * trauma
	offset = Vector2(
		rng.randf_range(-1.0, 1.0) * max_offset * shake,
		rng.randf_range(-1.0, 1.0) * max_offset * shake
	)

func wait_for_trauma_to_end() -> void:
	while trauma > 0.0:
		await get_tree().process_frame

func is_shaking() -> bool:
	return trauma > 0.0
