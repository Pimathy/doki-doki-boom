extends Area2D

signal character_entered(body, sender)

func _ready() -> void:
	var tuto = self.get_parent().get_parent()
	self.connect("character_entered", tuto._on_character_entered)

func _on_body_entered(body: Node2D) -> void:
	if body.get_parent() == %ActiveManager and body == %ActiveManager.current_player:
		emit_signal("character_entered", body, self)
