extends Node2D

@onready var player = $ActiveManager.current_player

func _ready():
	player.inversed_controls = 1
	
	$Bomb.visible = false
	$Bomb.get_node("CollisionShape2D").set_deferred("disabled", true)
	$AudioStreamPlayer.play()
	get_parent().max_time = 45
	$Trashcan/Area2D/AnimatedSprite2D.play("empty")
	$Label.visible = false
	for obstacle in [$Orange, $Red, $Blue, $Green]:
		obstacle.get_node("Door").get_node("AnimatedSprite2D").play("close")
		obstacle.get_node("Door").get_node("CollisionShape2D").set_deferred("disabled", false)
		obstacle.get_node("Button").get_node("AnimatedSprite2D").play("off")

func _on_simple_button_pressed(_body, sender):
	sender.get_node("AnimatedSprite2D").play("on")
	
	if sender.get_parent() == $Red:
		$Label.visible = true
		
	if not sender.already_pressed:
		sender.get_node("AudioStreamPlayer").play()
	await get_tree().create_timer(0.5).timeout
	if not sender.already_pressed:
		sender.get_parent().get_node("Door").get_node("AudioStreamPlayer").play()
	sender.get_parent().get_node("Door").get_node("AnimatedSprite2D").play("open")
	sender.get_parent().get_node("Door").get_node("CollisionShape2D").set_deferred("disabled", true)


func _on_area_2d_body_exited(_body: Node2D) -> void:
	player = $ActiveManager.current_player
	player.can_throw = false

## When the player enters a throwing zone
func _on_character_entered(body: Node2D, sender: Area2D) -> void:
	player = $ActiveManager.current_player
	if sender.overlaps_body(body) and player.holds_bomb:
		player.direction = sender.get_parent()
		player.can_throw = true

func _on_character_entered_bomb(body: Node2D, sender: Area2D) -> void:
	player = $ActiveManager.current_player
	if sender.overlaps_body(body) and not player.holds_bomb:
		player.holds_bomb = true
		player.can_throw = false
		$Bomb.sprite.stop()
		$Bomb.visible = false
		$Bomb.get_node("CollisionShape2D").set_deferred("disabled", true)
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
