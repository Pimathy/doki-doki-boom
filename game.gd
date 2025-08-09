extends Node2D

@onready var time = $Time/Timer
@onready var bar = $Time/ProgressBar

const TUTORIAL = preload("res://tutorial/tutorial.tscn")

var max_time

func _ready():
	var tuto = TUTORIAL.instantiate()
	add_child(tuto)
	time.wait_time = max_time
	bar.max_value = max_time
	bar.value = max_time
	time.start()

func _process(delta):
	bar.value = time.time_left


func _on_timer_timeout() -> void:
	time.stop()
	$CanvasLayer.visible = true
	get_tree().paused = true

func remove_time(seconds):
	time.start(time.time_left - seconds)
