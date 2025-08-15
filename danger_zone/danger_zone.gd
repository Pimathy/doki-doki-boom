extends Area2D

@onready var time = $Timer
var TIME_BEFORE_EXPLOSION = 2.0

func _ready():
	time.one_shot = true
	$AnimatedSprite2D.play("default") # This animation is on loop, it doesn't end unless it's stopped
	time.start(TIME_BEFORE_EXPLOSION)
	await get_tree().create_timer(0.5).timeout
	$AudioStreamPlayer.play()

func _on_time_timeout() -> void:
	$AnimatedSprite2D.z_index = 30
	$AnimatedSprite2D.stop()
	$AnimatedSprite2D.frame = 0
	$AnimatedSprite2D.play("kaboom") # This animation is not looped, it should only play once
	await get_tree().create_timer(0.5).timeout # Create a safety time for the player to still pass through without taking damage
	
	if overlaps_body(%ActiveManager.current_player) and not %ActiveManager.current_player.movement_input_disabled:
		get_parent().get_parent().end_timer()


func _on_animated_sprite_2d_animation_finished() -> void:
	$AnimatedSprite2D.z_index = 0
	await get_tree().create_timer(1.0).timeout # wait a little before starting the animation again
	
	$AnimatedSprite2D.play("default")
	time.start(TIME_BEFORE_EXPLOSION)
	await get_tree().create_timer(0.5).timeout
	$AudioStreamPlayer.play()
