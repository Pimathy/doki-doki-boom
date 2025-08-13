extends Node2D

@onready var time = $Time/Timer
@onready var bar = $Time/ProgressBar

# The scenes to switch levels
const TITLE_SCREEN = preload("res://title/title.tscn")
const TUTORIAL = preload("res://tutorial/tutorial.tscn")
const LEVEL_1 = preload("res://level_1/level_1.tscn")
const LEVEL_2 = preload("res://level_2/level_2.tscn")
const LEVEL_3 = preload("res://level_3/level_3.tscn")
const LEVEL_4 = preload("res://level_4/level_4.tscn")
const LEVEL_5 = null

var current_scene = 0

var title
var tuto
var lvl1
var lvl2
var lvl3
var lvl4
var lvl5

var max_time

func _ready():
	print("ready")
	bar.visible = false
	
	title = LEVEL_4.instantiate()
	add_child(title)
	
	bar.visible = true
	time.wait_time = max_time # The timer's total time that's going to be counted down
	bar.max_value = max_time # Total time for the bar
	bar.value = max_time # The timer's bar starts at this value
	time.start()
	
	#await get_tree().create_timer(5.0).timeout
	#switch_level()
	

func switch_level():
	match current_scene:
		0:
			if title:
				title.queue_free()
			tuto = TUTORIAL.instantiate()
			add_child(tuto)
		1:
			tuto.queue_free()
			lvl1 = LEVEL_1.instantiate()
			add_child(lvl1)
		2:
			remove_child(lvl1)
			lvl2 = LEVEL_2.instantiate()
			add_child(lvl2)
		3:
			remove_child(lvl2)
			lvl3 = LEVEL_3.instantiate()
			add_child(lvl3)
		4:
			remove_child(lvl3)
			lvl4 = LEVEL_4.instantiate()
			add_child(lvl4)
		#5:
			#remove_child(lvl4)
			#lvl5 = LEVEL_5.instantiate()
			#add_child(lvl5)
	
	current_scene += 1
	
	if current_scene > 5:
			current_scene = 0
			lvl3.queue_free()
			title = TITLE_SCREEN.instantiate()
			add_child(title)
			
	$Background.play("background")
	
	if current_scene != 0:
		bar.visible = true
		time.wait_time = max_time # The timer's total time that's going to be counted down
		bar.max_value = max_time # Total time for the bar
		bar.value = max_time # The timer's bar starts at this value
		time.start()
	else:
		await get_tree().create_timer(5.0).timeout
		switch_level()

func _process(_delta):
	if not time.is_stopped():
		bar.value = time.time_left # every second the bar's value is updated
		


func _on_timer_timeout() -> void:
	$GameOver/AudioStreamPlayer.play()
	bar.visible = false
	time.stop()
	$GameOver.visible = true # Shows game over screen
	get_tree().paused = true # The rest of the game is paused
	
	match current_scene:
		1:
			tuto.get_node("AudioStreamPlayer").stop()
		2:
			lvl1.get_node("AudioStreamPlayer").stop()
		2:
			lvl2.get_node("AudioStreamPlayer").stop()
		3:
			lvl3.get_node("AudioStreamPlayer").stop()
		#4:
			#lvl4.get_node("AudioStreamPlayer").stop()
		#5:
			#lvl5.get_node("AudioStreamPlayer").stop()
	
	await get_tree().create_timer(5.0).timeout
	$GameOver/AudioStreamPlayer.stop()
	switch_level()
	$GameOver.visible = false
	get_tree().paused = false

func victory():
	await get_tree().create_timer(5.0).timeout
	$Victory/AudioStreamPlayer.stop()
	switch_level()
	$Victory.visible = false
	get_tree().paused = false

func remove_time(seconds):
	if time.time_left > seconds :
		time.start(time.time_left - seconds)
	else:
		end_timer()

func end_timer():
	time.start(0.1)
