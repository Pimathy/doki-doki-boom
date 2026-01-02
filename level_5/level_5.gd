extends Node2D

var sender_button1
var sender_button2

@onready var player = $ActiveManager.current_player

func _ready():
	player.inversed_controls = 1
	
	$Bomb.visible = false
	$Bomb.get_node("CollisionShape2D").set_deferred("disabled", true)
	
	$AudioStreamPlayer.play()
	
	for i in [$Blue1, $Blue2, $Green, $Red]:
		i.get_node("Button").get_node("AnimatedSprite2D").play("off")
		i.get_node("Door").get_node("AnimatedSprite2D").play("close")
		i.get_node("Door").get_node("CollisionShape2D").set_deferred("disabled", false)
	
	%Trashcan/Area2D/AnimatedSprite2D.play("empty")
	
	$Orange2/Button1/AnimatedSprite2D.play("off")
	$Orange2/Button2/AnimatedSprite2D.play("off")
	
	for i in [$Red2, $Orange1]:
		i.get_node("Button").get_node("AnimatedSprite2D").play("off")
		i.get_node("Door").get_node("AnimatedSprite2D").play("close")
		i.get_node("Door").get_node("CollisionShape2D").set_deferred("disabled", false)
		i.get_node("Door2").get_node("AnimatedSprite2D").play("close")
		i.get_node("Door2").get_node("CollisionShape2D").set_deferred("disabled", false)
		i.get_node("Door3").get_node("AnimatedSprite2D").play("close")
		i.get_node("Door3").get_node("CollisionShape2D").set_deferred("disabled", false)
		i.get_node("Door4").get_node("AnimatedSprite2D").play("close")
		i.get_node("Door4").get_node("CollisionShape2D").set_deferred("disabled", false)
	
	get_parent().max_time = 50
	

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
	
	if sender_button1.get_parent() == sender_button2.get_parent() and sender_button1.get_parent() == $Orange2:
		%ActiveManager.current_player.inversed_controls = -1
		get_parent().get_node("Warning").visible = true
		get_parent().get_node("Warning").get_node("Label").visible = false
	
	elif sender_button1.get_parent() == sender_button2.get_parent():
		sender_button1.get_parent().get_node("Door").get_node("AudioStreamPlayer").play()
		sender_button1.get_parent().get_node("Door").get_node("AnimatedSprite2D").play("open")
		sender_button1.get_parent().get_node("Door").get_node("CollisionShape2D").set_deferred("disabled", true)
		sender_button1.get_node("AnimatedSprite2D").play("on")
		sender_button2.get_node("AnimatedSprite2D").play("on")
		sender_button1.is_on = true
		sender_button2.is_on = true
		sender_button1 = null
		sender_button2 = null
	
	
func _on_simple_button_pressed(_body, sender):
	if sender.get_parent() == $Orange1:
		%ActiveManager.current_player.inversed_controls = -1
		get_parent().get_node("Warning").visible = true
		get_parent().get_node("Warning").get_node("Label").visible = false
	
	sender.get_node("AnimatedSprite2D").play("on")
	if not sender.already_pressed:
		sender.get_node("AudioStreamPlayer").play()
	await get_tree().create_timer(0.5).timeout
	if not sender.get_parent() == $Red2 and not sender.get_parent() == $Orange1:
		if not sender.already_pressed:
			sender.get_parent().get_node("Door").get_node("AudioStreamPlayer").play()
		sender.get_parent().get_node("Door").get_node("AnimatedSprite2D").play("open")
		sender.get_parent().get_node("Door").get_node("CollisionShape2D").set_deferred("disabled", true)
	
	if sender.get_parent() == $Red2 and $Orange1/Door2/AnimatedSprite2D.animation == "close":
		$Red2/Door3/CollisionShape2D.set_deferred("disabled", true)
		$Red2/Door3/AnimatedSprite2D.play("open")
		$Red2/Door2/CollisionShape2D.set_deferred("disabled", true)
		$Red2/Door2/AnimatedSprite2D.play("open")
		$Red2/Door/CollisionShape2D.set_deferred("disabled", true)
		$Red2/Door/AnimatedSprite2D.play("open")
		$Red2/Door4/CollisionShape2D.set_deferred("disabled", true)
		$Red2/Door4/AnimatedSprite2D.play("open")
		
		$Orange1/Door3/CollisionShape2D.set_deferred("disabled", false)
		$Orange1/Door3/AnimatedSprite2D.play("close")
		$Orange1/Door2/CollisionShape2D.set_deferred("disabled", false)
		$Orange1/Door2/AnimatedSprite2D.play("close")
		$Orange1/Door/CollisionShape2D.set_deferred("disabled", false)
		$Orange1/Door/AnimatedSprite2D.play("close")
		$Orange1/Door4/CollisionShape2D.set_deferred("disabled", false)
		$Orange1/Door4/AnimatedSprite2D.play("close")
		
		await get_tree().create_timer(0.5).timeout
		$Red2/Door2/AudioStreamPlayer.play()
		
	elif sender.get_parent() == $Orange1 and $Red2/Door2/AnimatedSprite2D.animation == "close":
		$Orange1/Door3/CollisionShape2D.set_deferred("disabled", true)
		$Orange1/Door3/AnimatedSprite2D.play("open")
		$Orange1/Door2/CollisionShape2D.set_deferred("disabled", true)
		$Orange1/Door2/AnimatedSprite2D.play("open")
		$Orange1/Door/CollisionShape2D.set_deferred("disabled", true)
		$Orange1/Door/AnimatedSprite2D.play("open")
		$Orange1/Door4/CollisionShape2D.set_deferred("disabled", true)
		$Orange1/Door4/AnimatedSprite2D.play("open")
		
		$Red2/Door3/CollisionShape2D.set_deferred("disabled", false)
		$Red2/Door3/AnimatedSprite2D.play("close")
		$Red2/Door2/CollisionShape2D.set_deferred("disabled", false)
		$Red2/Door2/AnimatedSprite2D.play("close")
		$Red2/Door/CollisionShape2D.set_deferred("disabled", false)
		$Red2/Door/AnimatedSprite2D.play("close")
		$Orange1/Door4/CollisionShape2D.set_deferred("disabled", true)
		$Orange1/Door4/AnimatedSprite2D.play("open")
		
		await get_tree().create_timer(0.5).timeout
		$Orange1/Door2/AudioStreamPlayer.play()
	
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
