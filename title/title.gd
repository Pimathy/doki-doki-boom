extends Node2D

func _ready():
	$AudioStreamPlayer.play()


func _on_button_pressed() -> void:
	get_parent()._on_next_pressed()
