extends Node2D

func _ready():
	$AudioStreamPlayer.play()
	$Credits.visible = false
	$Controls.visible = false


func _on_button_pressed() -> void:
	get_parent()._on_next_pressed()


func _on_button_2_pressed() -> void:
	$Credits.visible = true


func _on_back_pressed() -> void:
	$Credits.visible = false
	$Controls.visible = false


func _on_button_3_pressed() -> void:
	$Controls.visible = true
