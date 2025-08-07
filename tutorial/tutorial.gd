extends Node2D

# when the player steps on the button, the door opens
func _on_button_body_entered(body: Node2D) -> void:
	$Door.visible = false
	$Door/CollisionShape2D.set_deferred("disabled", true)


func _on_character_entered(body: Node2D, sender: Area2D) -> void:
	if sender.overlaps_body(body):
		$ActiveManager.current_player.can_throw = true


func _on_area_2d_body_exited(body: Node2D) -> void:
	$ActiveManager.current_player.can_throw = false
