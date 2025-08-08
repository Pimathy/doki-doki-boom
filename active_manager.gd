extends Node

@onready var current_player = $Player1 # When the game starts the character that can be moved
var players: Array[CharacterBody2D] = [] # All characters on screen

func _ready():
	current_player.is_active_player = true
	current_player.holds_bomb = true
	current_player.sprite.play("down_bombdzzd")

func _set_active_player(player):
	current_player.is_active_player = false
	current_player.holds_bomb = false
	current_player.can_throw = false
	current_player.direction = null
	
	current_player = player
	current_player.is_active_player = true
	current_player.holds_bomb = true
	current_player.can_throw = false
	current_player.direction = null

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
