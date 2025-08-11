extends Node2D

func _ready():
	$Area2D/AnimatedSprite2D.play("fire")

func _on_area_2d_body_entered(body: Node2D) -> void:
	get_parent().get_parent().remove_time(5.0)
	await get_tree().create_timer(1.0).timeout
	if $Area2D.overlaps_body(body) and get_parent().get_parent().time.time_left >= 0.0:
		_on_area_2d_body_entered(body)
