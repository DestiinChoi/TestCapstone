extends Sprite2D

@export var turn_speed: float = 10.0
@export var kickback_distance: float = 10.0
@export var kickback_rotation_deg: float = 12.0
@export var recovery_speed: float = 18.0
@export var max_kickback: float = 20.0

@onready var gun_sprite : Sprite2D = $Sprite2D
@onready var pivot : Marker2D = $".."

var _recoil_offset: float = 0.0
var _recoil_angle: float = 0.0

func _process(delta: float) -> void:
	if pivot.global_position.x > gun_sprite.global_position.x:
		gun_sprite.scale.y = -1
	elif pivot.global_position.x < gun_sprite.global_position.x:
		gun_sprite.scale.y = 1
		
	var target_angle: float = (get_global_mouse_position() - global_position).angle()
	global_rotation = lerp_angle(global_rotation, target_angle, 1.0 - exp(-turn_speed * delta))

	_recoil_offset = lerp(_recoil_offset, 0.0, recovery_speed * delta)
	_recoil_angle = lerp(_recoil_angle, 0.0, recovery_speed * delta)

	gun_sprite.position = Vector2(-_recoil_offset, 0.0)
	gun_sprite.rotation_degrees = -_recoil_angle

func fire() -> void:
	_recoil_offset = min(_recoil_offset + kickback_distance, max_kickback)
	_recoil_angle = clamp(_recoil_angle + kickback_rotation_deg, -25.0, 25.0)
