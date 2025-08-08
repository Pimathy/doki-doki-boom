extends Area2D

@onready var sprite = $AnimatedSprite2D

signal character_entered_bomb(body, sender)

var first_time_pickup = true
@onready var player = %ActiveManager.current_player

func _ready() -> void:
	var level = get_parent()
	connect("character_entered_bomb", level._on_character_entered_bomb)
	

func _on_body_entered(body: Node2D) -> void:
	player = %ActiveManager.current_player
	if body.get_parent() == %ActiveManager and (body == player):
		if first_time_pickup:
			first_time_pickup = false
		else :
			emit_signal("character_entered_bomb", body, self)
	

func _on_body_exited(body: Node2D) -> void:
	player = %ActiveManager.current_player
	await get_tree().create_timer(1.0).timeout
	if player.sprite.flip_h:
		player.sprite.flip_h = false
