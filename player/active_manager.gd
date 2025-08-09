extends Node

@onready var current_player = $Player1 # When the game starts the character that can be moved
@onready var players = get_children() # All characters on screen

func _ready():
	current_player.is_active_player = true
	current_player.holds_bomb = true
	current_player.sprite.play("down_bomb")
	

func _set_active_player(player):
	current_player.is_active_player = false
	current_player.holds_bomb = false
	
	current_player = player
	current_player.is_active_player = true
	current_player.holds_bomb = true
	current_player.can_throw = true
	

func _set_animation_player(player):
	player.sprite.play("down_bomb")

# gets the closest character to switch
func get_closest_character():
	var closest_player = null
	var min_distance = INF
	
	for player in players:
		if player == current_player:
			continue

		var distance = current_player.global_position.distance_to(player.global_position)
		if distance < min_distance:
			min_distance = distance
			closest_player = player

	if closest_player:
		_set_active_player(closest_player)
		_set_animation_player(closest_player)

func play_end():
	%Trashcan/Area2D/AnimatedSprite2D.play("full")
	for p in players:
		p.movement_input_disabled = true
		p.sprite.play("happy")
