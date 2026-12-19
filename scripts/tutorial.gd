extends Node2D

@onready var player = $ActiveManager.current_player
var door_open = false

func _ready():
	get_parent().max_time = 35 # Sets the timer for this level
	player.inversed_controls = 1
	
	$Bomb.visible = false
	$Bomb.get_node("CollisionShape2D").set_deferred("disabled", true)
	
	$AudioStreamPlayer.play()
	
	# Resets the animations
	$Label.visible = false
	$Label2.visible = false
	$Label3.visible = false
	$Trashcan/Area2D/AnimatedSprite2D.play("empty")
	$Button/AnimatedSprite2D.play("off")
	$Door/AnimatedSprite2D.play("close")
	

# Allows other nodes to get the bomb easily
func get_bomb():
	return $Bomb

## when the player steps on the button, the door opens
func _on_button_body_entered(_body: Node2D) -> void:
	if not door_open:
		$Button/AnimatedSprite2D.play("on")
		$Button/AudioStreamPlayer.play()
		await get_tree().create_timer(0.5).timeout
		$Door/AnimatedSprite2D.play("open")
		$Door/CollisionShape2D.set_deferred("disabled", true)
		$Door/AudioStreamPlayer.play()
		door_open = true

## When the player enters a throwing zone
func _on_character_entered(body: Node2D, sender: Area2D) -> void:
	player = $ActiveManager.current_player
	if sender.get_parent() == %Trashcan:
		$Label3.visible = true
	if sender.overlaps_body(body) and player.holds_bomb:
		player.direction = sender.get_parent()
		player.can_throw = true
	
	if sender.already_enterred:
		$Label.visible = true
		await get_tree().create_timer(1.0).timeout
		$Label2.visible = true

## When the player exits a throwing zone, they can't throw anymore
func _on_area_2d_body_exited(_body: Node2D) -> void:
	player = $ActiveManager.current_player
	player.can_throw = false

## To pick up the bomb
func _on_character_entered_bomb(body: Node2D, sender: Area2D) -> void:
	player = $ActiveManager.current_player
	if sender.overlaps_body(body) and not player.holds_bomb:
		player.holds_bomb = true
		$Bomb.get_node("CollisionShape2D").set_deferred("disabled", true)
		$Bomb.sprite.stop()
		$Bomb.visible = false
		player.update_animation()

func drop_bomb():
	player = $ActiveManager.current_player
	$Bomb.global_position = player.global_position
	$Bomb.get_node("CollisionShape2D").set_deferred("disabled", false)
	$Bomb.visible = true
	$Bomb.sprite.play("default")
	player.holds_bomb = false
	player.can_throw = false
	player.update_animation()
