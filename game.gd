extends Node2D

@onready var time = $Time/Timer
@onready var bar = $Time/ProgressBar

# The scenes to switch levels
const TITLE_SCREEN = null
const TUTORIAL = preload("res://tutorial/tutorial.tscn")
const LEVEL_1 = null
const LEVEL_2 = null
const LEVEL_3 = null
const LEVEL_4 = null
const LEVEL_5 = null

var max_time

func _ready():
	$Background.play("background")
	var tuto = TUTORIAL.instantiate()
	add_child(tuto)
	time.wait_time = max_time # The timer's total time that's going to be counted down
	bar.max_value = max_time # Total time for the bar
	bar.value = max_time # The timer's bar starts at this value
	time.start()

func _process(delta):
	bar.value = time.time_left # every second the bar's value is updated


func _on_timer_timeout() -> void:
	time.stop()
	$CanvasLayer.visible = true # Shows game over screen
	get_tree().paused = true # The rest of the game is paused

func remove_time(seconds):
	time.start(time.time_left - seconds)
