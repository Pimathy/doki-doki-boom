extends Node2D

var sender_button1
var sender_button2

@onready var player = $ActiveManager.current_player

func _ready():
	player.inversed_controls = -1
	
	$Bomb.visible = false
	$Bomb.get_node("CollisionShape2D").set_deferred("disabled", true)
	$Label.visible = false
	
	$AudioStreamPlayer.play()
	
	get_parent().max_time = 40

	%Trashcan/Area2D/AnimatedSprite2D.play("empty")
	
	$Red/Door/AnimatedSprite2D.play("close")
	$Red/Door/AnimatedSprite2D2.play("close")
	$Red/Door/CollisionShape2D.set_deferred("disabled", false)
	$Red/Door/CollisionShape2D2.set_deferred("disabled", false)
	$Red/Button1/AnimatedSprite2D.play("off")
	$Red/Button2/AnimatedSprite2D.play("off")
	
	$Blue/Door/AnimatedSprite2D.play("close")
	$Blue/Door/CollisionShape2D.set_deferred("disabled", false)
	$Blue/Button/AnimatedSprite2D.play("off")

func _on_button_left(_body, sender):
	if sender == sender_button1:
		sender_button1.is_on = false
		sender_button1 = null
	if sender == sender_button2:
		sender_button2.is_on = false
		sender_button2 = null


func _on_button_pressed(body, sender):
	player = %ActiveManager.current_player
	if body == player or body == $Bomb:
		if not sender_button1:
			sender_button1 = sender
			sender_button1.is_on = true
		elif not sender_button2 and sender != sender_button1:
			sender_button2 = sender
			sender_button2.is_on = true
	
	check_two_buttons()

func check_two_buttons():
	if not sender_button1 or not sender_button2: 
		return
	
	if not sender_button1.is_on or not sender_button2.is_on:
		return
	
	if sender_button1.get_parent() == sender_button2.get_parent():
		sender_button1.get_parent().get_node("Door").get_node("AudioStreamPlayer").play()
		sender_button1.get_parent().get_node("Door").get_node("AnimatedSprite2D").play("open")
		sender_button1.get_parent().get_node("Door").get_node("AnimatedSprite2D2").play("open")
		sender_button1.get_parent().get_node("Door").get_node("CollisionShape2D").set_deferred("disabled", true)
		sender_button1.get_parent().get_node("Door").get_node("CollisionShape2D2").set_deferred("disabled", true)
		sender_button1.get_node("AnimatedSprite2D").play("on")
		sender_button2.get_node("AnimatedSprite2D").play("on")
		sender_button1.is_on = true
		sender_button2.is_on = true
		sender_button1 = null
		sender_button2 = null
	
	
func _on_simple_button_pressed(_body, sender):
	sender.get_node("AnimatedSprite2D").play("on")
	if not sender.already_pressed:
		sender.get_node("AudioStreamPlayer").play()
	await get_tree().create_timer(0.5).timeout
	if not sender.already_pressed:
		sender.get_parent().get_node("Door").get_node("AudioStreamPlayer").play()
	sender.get_parent().get_node("Door").get_node("AnimatedSprite2D").play("open")
	sender.get_parent().get_node("Door").get_node("CollisionShape2D").set_deferred("disabled", true)
	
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


func _on_area_2d_body_exited(_body: Node2D) -> void:
	player = $ActiveManager.current_player
	player.can_throw = false

func _on_character_entered(body: Node2D, sender: Area2D) -> void:
	player = $ActiveManager.current_player
	if sender.overlaps_body(body) and player.holds_bomb:
		player.direction = sender.get_parent()
		player.can_throw = true
