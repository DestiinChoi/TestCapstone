extends Sprite2D

@onready var anim: AnimationPlayer = $AnimationPlayer

func play_idle_animation():
	$AnimationPlayer.play("idle")
	
func play_walk_animation():
	$AnimationPlayer.play("walk")
