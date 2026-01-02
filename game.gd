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
const LEVEL_5 = preload("res://level_5/level_5.tscn")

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
	bar.visible = false
	
	title = TITLE_SCREEN.instantiate()
	add_child(title)
	
	$GameOver.visible = false
	$Victory.visible = false
	$Intro.visible = false
	$Outro.visible = false
	$Pause.visible = false
	$Warning.visible = false
	$Warning/Label.visible = true
	

func switch_level():
	$GameOver/AudioStreamPlayer.stop()
	$Victory/AudioStreamPlayer.stop()
	$GameOver.visible = false
	$Victory.visible = false
	$Warning.visible = false
	$Warning/Label.visible = true
	get_tree().paused = false
		
	match current_scene:
		-1:
			title = TITLE_SCREEN.instantiate()
			add_child(title)
		0:
			if title:
				title.queue_free()
			
			$Intro.visible = true
			$Intro/AudioStreamPlayer.play()
			await get_tree().create_timer(10.0).timeout
			$Intro.visible = false
			$Intro/AudioStreamPlayer.stop()
		
			tuto = TUTORIAL.instantiate()
			if $Time/ProgressBar.rotation != deg_to_rad(0):
				$Time/ProgressBar.rotation = deg_to_rad(0)
			$Time/ProgressBar.global_position = Vector2(7,5)
			$Warning.global_position = Vector2(151, 13)
			add_child(tuto)
		1:
			tuto.queue_free()
			lvl1 = LEVEL_1.instantiate()
			add_child(lvl1)
		2:
			lvl1.queue_free()
			lvl2 = LEVEL_2.instantiate()
			add_child(lvl2)
		3:
			lvl2.queue_free()
			lvl3 = LEVEL_3.instantiate()
			add_child(lvl3)
		4:
			lvl3.queue_free()
			lvl4 = LEVEL_4.instantiate()
			add_child(lvl4)
		5:
			lvl4.queue_free()
			lvl5 = LEVEL_5.instantiate()
			add_child(lvl5)
			$Time/ProgressBar.rotation = deg_to_rad(-90)
			$Time/ProgressBar.global_position = Vector2(3, 212)
			$Warning.global_position = Vector2(16, 232)
	
	current_scene += 1
	$Background.play("background")
	
	if current_scene != 0:
		bar.visible = true
		time.wait_time = max_time # The timer's total time that's going to be counted down
		bar.max_value = max_time # Total time for the bar
		bar.value = max_time # The timer's bar starts at this value
		time.start()

func _process(_delta):
	if not time.is_stopped():
		bar.value = time.time_left # every second the bar's value is updated
		

func retry():
	$GameOver/AudioStreamPlayer.stop()
	$Victory/AudioStreamPlayer.stop()
	$GameOver.visible = false
	$Victory.visible = false
	$Warning.visible = false
	$Warning/Label.visible = true
	get_tree().paused = false
	bar.visible = false
		
	match current_scene:
		1:
			tuto.queue_free()
			tuto = TUTORIAL.instantiate()
			add_child(tuto)
		2:
			lvl1.queue_free()
			lvl1 = LEVEL_1.instantiate()
			add_child(lvl1)
		3:
			lvl2.queue_free()
			lvl2 = LEVEL_2.instantiate()
			add_child(lvl2)	
		4:
			lvl3.queue_free()
			lvl3 = LEVEL_3.instantiate()
			add_child(lvl3)
		5:
			lvl4.queue_free()
			lvl4 = LEVEL_4.instantiate()
			add_child(lvl4)
		6:
			lvl5.queue_free()
			lvl5 = LEVEL_5.instantiate()
			add_child(lvl5)
	
	$Background.play("background")
	
	if current_scene != 0:
		bar.visible = true
		time.wait_time = max_time # The timer's total time that's going to be counted down
		bar.max_value = max_time # Total time for the bar
		bar.value = max_time # The timer's bar starts at this value
		time.start()

func _on_timer_timeout() -> void:
	if not $Victory.visible:
		$GameOver/AudioStreamPlayer.play()
		bar.visible = false
		time.stop()
		$GameOver.visible = true # Shows game over screen
		get_tree().paused = true # The rest of the game is paused

func remove_time(seconds):
	if time.time_left > seconds :
		time.start(time.time_left - seconds)
	else:
		end_timer()

func end_timer():
	time.start(0.1)


func _on_retry_pressed() -> void:
	if $Pause.visible:
		time.paused = false
		$Pause.visible = false
		get_tree().paused = false
	retry()

func _on_next_pressed() -> void:	
	$Victory/AnimatedSprite2D.stop()
	if current_scene > 5:
		current_scene = -1
	
	switch_level()

func play_outro():
	lvl5.queue_free()
	bar.visible = false
	$Outro.visible = true
	$Outro/AudioStreamPlayer.play()
	await get_tree().create_timer(10.0).timeout
	$Outro.visible = false
	$Outro/AudioStreamPlayer.stop()
	_on_next_pressed()


func _on_continue_pressed() -> void:
	time.paused = false
	$Pause.visible = false
	get_tree().paused = false

func _input(_event: InputEvent) -> void:
	if Input.is_action_just_pressed("debug"):
		switch_level()
	
	if Input.is_action_just_pressed("pause") and current_scene > 0 and not $GameOver.visible and not $Victory.visible:
		time.paused = not time.paused
		$Pause.visible = not $Pause.visible
		get_tree().paused = not get_tree().paused
