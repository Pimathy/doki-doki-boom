extends Node

@onready var current_player = %Player1 # When the game starts the character that can be moved
var players: Array[CharacterBody2D] = [] # All characters on screen

func _ready():
	current_player.is_active_player = true

func set_active_player(player):
	current_player.is_active_player = false
	
	current_player = player
	current_player.is_active_player = true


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
		set_active_player(closest_player)

# checks if you're in a zone where you can throw
func can_throw():
	var throwing_zones = %ThrowingZones.get_children()
	var is_in_zone = false
	
	for zone in throwing_zones:
		if is_in_zone:
			break
		if zone.overlaps_body(current_player):
			is_in_zone = true
	
	return is_in_zone


func _on_button_body_entered(body: Node2D) -> void:
	%Door.visible = false
	%Door/CollisionShape2D.set_deferred("disabled", true)
