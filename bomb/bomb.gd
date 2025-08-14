extends Area2D

@onready var sprite = $AnimatedSprite2D
@onready var player = %ActiveManager.current_player

# When the player enters the bomb, it sends itself and the player
signal character_entered_bomb(body, sender)

# Makes it so that when the player drops the bomb they don't immediately pick it up
var just_dropped = true 

func _ready() -> void:
	var level = get_parent()
	connect("character_entered_bomb", level._on_character_entered_bomb)
	

func _on_body_entered(body: Node2D) -> void:
	player = %ActiveManager.current_player
	if body == player: # Makes sure the player is the one picking it up so that it doesn't interact with the floor
		if just_dropped:
			just_dropped = false
			await get_tree().create_timer(1.0).timeout # Allows for a short cooldown to not pick up the bomb as soon as it's down
		else :
			emit_signal("character_entered_bomb", body, self)
			just_dropped = true
			global_position = get_parent().global_position
	
