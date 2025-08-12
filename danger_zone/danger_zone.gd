extends Area2D

@onready var time = $Timer
var MAX_COOLDOWN = 2.0

func _ready():
	$AnimatedSprite2D.play("default")
	time.start(MAX_COOLDOWN)

func _on_timer_timeout() -> void:
	time.stop()
	$AnimatedSprite2D.z_index = 30
	$AnimatedSprite2D.play("kaboom")
	
	if overlaps_body(%ActiveManager.current_player):
		print("boom")

	


func _on_animated_sprite_2d_animation_finished() -> void:
	$AnimatedSprite2D.z_index = 0
	$AnimatedSprite2D.stop()
	$AnimatedSprite2D.play("default")
	time.start(MAX_COOLDOWN)
