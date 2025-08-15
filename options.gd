extends Button

@onready var normal_text_size =  $Label.get_theme_font_size("font_size")

func _on_mouse_entered() -> void:
	$AudioStreamPlayer.play()
	$Label.add_theme_font_size_override("font_size", normal_text_size+1)


func _on_mouse_exited() -> void:
	$Label.add_theme_font_size_override("font_size", normal_text_size)
