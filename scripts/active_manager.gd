## Manages which character is played
extends Node

@onready var current_player = $Player1 # The character that can be moved
@onready var players = get_children() # All characters on screen

var first_throw = true # is only used showing a label in level 4

func _ready():
	print("ActiveManager: ", self)
	print("Player1: ", current_player)
	print("Player1 script: ", current_player.get_script())
	print("Player1 scene file: ", current_player.scene_file_path)
	current_player.is_active_player = true
	current_player.holds_bomb = true
	current_player.sprite.play("down_bomb")
	
	current_player.sprite.z_index = 26
	

## Switch which character is the active one
func _set_active_player(player):
	current_player.is_active_player = false
	current_player.holds_bomb = false
	current_player.can_throw = false
	current_player.sprite.z_index = 0
	current_player.get_node("Walk").stop()
	
	if first_throw and get_parent().get_parent().current_scene == 5:
		first_throw = false
		get_parent().get_node("Label").visible = true
		get_parent().get_parent().get_node("Warning").visible = true
		
	var inversed = (current_player.inversed_controls == -1)
	if inversed:
		current_player.inversed_controls = 1
	
	current_player = player
	current_player.is_active_player = true
	current_player.holds_bomb = true
	current_player.sprite.z_index = 30
	
	# this checks every throwing zone for the direction of the player to check if they should be allowed to throw or not
	if current_player.direction:
		for area in current_player.direction.get_children(): 
			area._on_body_entered(current_player)
	
	if inversed:
		current_player.inversed_controls = -1
	

func _set_animation_player(player):
	player.sprite.play("down_bomb")

## gets the closest character to switch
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

## Ends the level
func play_end():
	%Trashcan/Area2D/AnimatedSprite2D.play("full") # Closes the trashcan
	for p in players:
		p.movement_input_disabled = true # Makes sure no one can move
		p.sprite.play("happy") # Plays the winning animation
	get_parent().get_node("AudioStreamPlayer").stop()
	get_parent().get_parent().time.stop()
	
	if get_parent().get_parent().current_scene < 6:
		get_parent().get_parent().get_node("Victory").visible = true
		get_parent().get_parent().get_node("Victory").get_node("AnimatedSprite2D").play("victory")
	else:
		get_parent().get_parent().play_outro()
