extends Area2D

signal button_pressed(body, sender)
signal button_left(body, sender)

var is_on = false

func _ready() -> void:
	var level = get_parent().get_parent()
	connect("button_pressed", level._on_button_pressed) # Links the level's treatment for the player entering the throwing zone
	connect("button_left", level._on_button_left)

## Checks what enterred and sends a signal if what enterred is the player or the bomb 
func _on_body_entered(body: Node2D) -> void:	
	if get_parent() == get_parent().get_parent().get_node("Blue") and get_parent().get_parent().get_parent().name=="Level2":
		get_parent().get_parent().get_node("Label").visible = true
	if not is_on and body == %ActiveManager.current_player or body == get_parent().get_parent().get_node("Bomb"):
		emit_signal("button_pressed", body, self)
		$AnimatedSprite2D.play("on")
		is_on = true
		$AudioStreamPlayer.play()

func _on_body_exited(body: Node2D) -> void:
	var bomb = get_parent().get_parent().get_node("Bomb")
	
	if self == get_parent().get_node("Button1"):
		if is_on and get_parent().get_node("Button2").is_on:
			return
	
	if self == get_parent().get_node("Button2"):
		if is_on and get_parent().get_node("Button1").is_on:
			return
	
	if %ActiveManager and body == %ActiveManager.current_player or body == bomb:
		emit_signal("button_left", body, self)
		$AnimatedSprite2D.play("off")
		is_on = false
		if overlaps_area(bomb):
			_on_body_entered(bomb)
