extends Node2D


func _on_button_body_entered(body: Node2D) -> void:
	$Door.visible = false
	$Door/CollisionShape2D.set_deferred("disabled", true)
