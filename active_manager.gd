extends Node

@onready var current_player = %Player1
@export var players: Array[CharacterBody2D] = []

func _ready():
	current_player.is_active_player = true

func set_active_player(player):
	current_player.is_active_player = false
	
	current_player = player
	current_player.is_active_player = true
	

func _input(event):
	if Input.is_action_just_pressed("throw"):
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
			var sprite = current_player.animated_sprite
			sprite.play("throwing")
			if sprite.frame == 6:
				sprite.stop()
				sprite.seek(0, true)
			set_active_player(closest_player)
