extends CharacterBody2D

signal health_depleted


@export var max_recoil_speed: float = 300.0

var recoil_velocity: Vector2 = Vector2.ZERO
var recoil_friction: float = 900.0

var health = 1000.0
var move_speed = 200


func _ready() -> void:
	$ProgressBar.value = health

func _physics_process(delta):
	var direction = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	var move_velocity = direction * move_speed
	recoil_velocity = recoil_velocity.move_toward(Vector2.ZERO, recoil_friction * delta)
	
	velocity = move_velocity + recoil_velocity
	move_and_slide()
	
	if velocity.x < 0:
		$Sprite2D.scale.x = -1
	elif velocity.x > 0:
		$Sprite2D.scale.x = 1
	if velocity.length() > 0.0:
		$Sprite2D.play_walk_animation()
	else: 
		$Sprite2D.play_idle_animation()

	const DAMAGE_RATE = 500.0
	var overlapping_mobs = %HurtBox.get_overlapping_bodies()
	if overlapping_mobs.size() > 0:
		health -= DAMAGE_RATE * overlapping_mobs.size() * delta
		%ProgressBar.value = health
		if health <= 0.0:
			health_depleted.emit()
			
func recoil(force: float, friction: float = 900.0, additive: bool = false) -> void:
	recoil_friction = friction
	
	var aim_dir: Vector2 = get_global_mouse_position() - global_position
	
	if aim_dir.is_zero_approx():
		aim_dir = Vector2.RIGHT.rotated(rotation)
	else:
		aim_dir = aim_dir.normalized()
	
	var push_dir: Vector2 = -aim_dir
	
	if additive:
		recoil_velocity = (recoil_velocity + push_dir * force).limit_length(max_recoil_speed)
	else:
		recoil_velocity = push_dir * force
