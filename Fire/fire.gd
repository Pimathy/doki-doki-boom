extends Area2D

func _ready():
	$AnimatedSprite2D.play("fire")

func _on_body_entered(body: Node2D) -> void:
	get_parent().get_parent().remove_time(5.0)
		
	if not body.get_node("Hurt").playing:
		body.get_node("Hurt").play()
	
	await get_tree().create_timer(1.0).timeout
	body.get_node("Hurt").stop()

	if overlaps_body(body) and get_parent().get_parent().time.time_left >= 0.0:
		_on_body_entered(body)
	


func _on_area_entered(area: Area2D) -> void:
	get_parent().get_parent().remove_time(5.0)
	await get_tree().create_timer(1.0).timeout

	if overlaps_area(area) and get_parent().get_parent().time.time_left >= 0.0:
		_on_area_entered(area)
