extends Node2D

func get_bomb():
	return $Bomb

# when the player steps on the button, the door opens
func _on_button_body_entered(body: Node2D) -> void:
	$Door.visible = false
	$Door/CollisionShape2D.set_deferred("disabled", true)


func _on_character_entered(body: Node2D, sender: Area2D) -> void:
	if sender.overlaps_body(body) and $ActiveManager.current_player.holds_bomb:
		$ActiveManager.current_player.can_throw = true


func _on_area_2d_body_exited(body: Node2D) -> void:
	$ActiveManager.current_player.can_throw = false

func _on_character_entered_bomb(body: Node2D, sender: Area2D) -> void:
	if sender.overlaps_body(body) and not $ActiveManager.current_player.holds_bomb:
		$ActiveManager.current_player.holds_bomb = true
		$ActiveManager.current_player.sprite.flip_h = true
		$Bomb.sprite.stop()
		$Bomb.visible = false
		$Bomb.is_pickable = false
