extends Area2D

@onready var time = $Timer
var MAX_COOLDOWN = 2.0

func _ready():
	$AnimatedSprite2D.play("default")
	time.start(MAX_COOLDOWN)
	await get_tree().create_timer(0.5).timeout
	$AudioStreamPlayer.play()

func _on_timer_timeout() -> void:
	$AnimatedSprite2D.z_index = 30
	$AnimatedSprite2D.play("kaboom")
	await get_tree().create_timer(0.5).timeout
	
	if overlaps_body(%ActiveManager.current_player):
		get_parent().get_parent().end_timer()

	


func _on_animated_sprite_2d_animation_finished() -> void:
	$AnimatedSprite2D.z_index = 0
	$AnimatedSprite2D.stop()
	$AnimatedSprite2D.play("default")
	time.start(MAX_COOLDOWN)
	await get_tree().create_timer(0.5).timeout
	$AudioStreamPlayer.play()
