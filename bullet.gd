extends Area2D


@onready var bullet_anim: AnimationPlayer = $AnimationPlayer
@onready var gun: Area2D = $"../../../.."

var travelled_distance = 0
var SPEED = 300
var damage_amount : int = 1

func _ready() -> void:
	bullet_anim.play("Fly")
	
func _physics_process(delta):

	const RANGE = 1200
	
	var direction = Vector2.RIGHT.rotated(rotation)
	position += direction * SPEED * delta
	
#code below is to make the bullet disperse and fade away
	travelled_distance += SPEED * delta
	if travelled_distance > RANGE:
		queue_free()



func _on_body_entered(body: Node2D) -> void:
	if body.has_method("take_damage"):
		if gun.shotgun:
			body.take_damage(1)
		else:
			body.take_damage(3)
		bullet_anim.play("Collide")
		SPEED = 0
	else:
		bullet_anim.play("Fly")
	await bullet_anim.animation_finished
	queue_free()
	
