extends Area2D

@onready var sprite = $AnimatedSprite2D
@onready var player = %ActiveManager.current_player

# When the player enters the bomb, it sends itself and the player
signal character_entered_bomb(body, sender)

# Fixes a glitch that doesn't allow to pick up the bomb
var first_time_pickup = true 

func _ready() -> void:
	var level = get_parent()
	connect("character_entered_bomb", level._on_character_entered_bomb)
	

func _on_body_entered(body: Node2D) -> void:
	player = %ActiveManager.current_player
	if body.get_parent() == %ActiveManager and (body == player): # Makes sure the player is the one picking it up so that it doesn't interact with the floor
		if first_time_pickup:
			first_time_pickup = false
		else :
			emit_signal("character_entered_bomb", body, self)
	
## Allows for a short cooldown to not pick up the bomb as soon as it's down
func _on_body_exited(body: Node2D) -> void: 
	player = %ActiveManager.current_player
	await get_tree().create_timer(1.0).timeout
