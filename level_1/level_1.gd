extends Node2D

@onready var player = $ActiveManager.current_player

func _ready():
	$AudioStreamPlayer.play()
	get_parent().max_time = 40
	$Trashcan/Area2D/AnimatedSprite2D.play("empty")
	for obstacle in [$Orange, $Red, $Blue, $Green]:
		obstacle.get_node("Door").get_node("AnimatedSprite2D").play("close")
		obstacle.get_node("Door").get_node("CollisionShape2D").set_deferred("disabled", false)
		obstacle.get_node("Button").get_node("AnimatedSprite2D").play("off")
	return

func _on_button_pressed(body, sender):
	sender.get_parent().get_node("Door").get_node("AnimatedSprite2D").play("open")
	sender.get_parent().get_node("Door").get_node("CollisionShape2D").set_deferred("disabled", true)
	sender.get_node("AnimatedSprite2D").play("on")


func _on_area_2d_body_exited(body: Node2D) -> void:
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
		player.update_animation()

func drop_bomb():
	player = $ActiveManager.current_player
	$Bomb.global_position = player.global_position
	$Bomb.visible = true
	$Bomb.sprite.play("default")
	player.holds_bomb = false
	player.can_throw = false
	player.update_animation()


func _on_area_2d_2_body_exited(body: Node2D) -> void:
	pass # Replace with function body.


func _on_area_2d_3_body_exited(body: Node2D) -> void:
	pass # Replace with function body.
