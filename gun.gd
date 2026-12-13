extends Area2D

@export var aim_lag := 10.0
@export var spread_per_bullet_deg: float = 10.0 
@export var bullet_count : int = 1
@export var shotgun : bool

@onready var fire_timer : Timer = $FireTimer
@onready var gun_sprite : Sprite2D = $WeaponPivot/Pistol/Sprite2D
@onready var main_camera : Camera2D = $"../MainCamera"
@onready var player : CharacterBody2D = $".."


var pistol_sprite_rect : Rect2 = Rect2(2.0, 0.0, 18.0, 14.0)

var shotgun_sprite_rect : Rect2 = Rect2(22.0, 0.0, 30.0, 14.0)



func _physics_process(delta):
	#var enemies_in_range = get_overlapping_bodies()
	#if enemies_in_range.size() > 0:
		#var target_enemy = enemies_in_range.front()
		#look_at(target_enemy.global_position)
	
	var target_angle: float = (get_global_mouse_position() - global_position).angle()
	global_rotation = lerp_angle(global_rotation, target_angle, 1.0 - exp(-aim_lag * delta))
	#look_at(mouse_pos)

func _process(_delta: float) -> void:

	if Input.is_action_pressed("shoot") and fire_timer.is_stopped():
		shoot()
		fire_timer.start()
		if shotgun:
			main_camera.shake(0.5, 0.7, 0.6, Vector2(16, 12), 0.05)
			player.recoil(400.0, 850.0, false)
		
	if Input.is_action_just_pressed("shotgun"):
		shotgun = true
		bullet_count = 4
		gun_sprite.region_rect = shotgun_sprite_rect
		fire_timer.wait_time = 0.75

		
	elif Input.is_action_just_pressed("pistol"):
		shotgun = false
		bullet_count = 1
		gun_sprite.region_rect = pistol_sprite_rect
		fire_timer.wait_time = 0.25

		

func shoot():
	const BULLET = preload("res://bullet.tscn")
	var total_spread_rad = deg_to_rad(spread_per_bullet_deg * (bullet_count - 1))
	$WeaponPivot/Pistol.fire()
	
		
	for i in range(bullet_count):
		
		var angle_offset = 0.0
		if bullet_count > 1:
			var step = total_spread_rad / (bullet_count - 1)
			angle_offset = -total_spread_rad / 2.0 + (step * i)
		var new_bullet = BULLET.instantiate()
		new_bullet.global_position = %ShootingPoint.global_position
		new_bullet.global_rotation = %ShootingPoint.global_rotation + angle_offset
		%ShootingPoint.add_child(new_bullet)
		
 
