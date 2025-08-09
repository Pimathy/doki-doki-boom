extends Area2D

signal character_entered(body, sender)

func _ready() -> void:
	var level = get_parent().get_parent()
	connect("character_entered", level._on_character_entered)

func _on_body_entered(body: Node2D) -> void:	
	if body.get_parent() == %ActiveManager and (body == %ActiveManager.current_player or body == get_parent().get_parent().get_bomb()):
		emit_signal("character_entered", body, self)
