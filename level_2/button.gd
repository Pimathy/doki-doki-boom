extends Area2D

signal simple_button_pressed(body, sender)
var already_pressed = false

func _ready() -> void:
	var level = get_parent().get_parent()
	connect("simple_button_pressed", level._on_simple_button_pressed) # Links the level's treatment for the player entering the throwing zone

## Checks what enterred and sends a signal if what enterred is the player or the bomb 
func _on_body_entered(body: Node2D) -> void:	
	if %ActiveManager and body.get_parent() == %ActiveManager and (body == %ActiveManager.current_player or body == get_parent().get_parent().get_node("Bomb")):
		emit_signal("simple_button_pressed", body, self)
		already_pressed = true
