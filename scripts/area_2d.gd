extends Area2D

# When the player enters the zone, it sends itself and the player
signal character_entered(body, sender)
var already_enterred = false # Checks if the first zone has already been enterred to display a text_box for the tutorial

func _ready() -> void:
	var level = get_parent().get_parent()
	connect("character_entered", level._on_character_entered) # Links the level's treatment for the player entering the throwing zone
	
	await get_tree().physics_frame
	await get_tree().physics_frame
	for overlap in get_overlapping_bodies():
		if overlap.get_parent() == %ActiveManager:
			overlap.direction = get_parent()

## Checks what enterred and sends a signal if what enterred is the player or the bomb 
func _on_body_entered(body: Node2D) -> void:	
	if body.get_parent() == %ActiveManager and (body == %ActiveManager.current_player or body == get_parent().get_parent().get_node("Bomb")):
		emit_signal("character_entered", body, self)
	if not already_enterred:
		already_enterred = true
