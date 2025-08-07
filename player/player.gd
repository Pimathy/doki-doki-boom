extends CharacterBody2D

@onready var active_manager = get_parent() #the thing that says which character should move
@onready var sprite = $AnimatedSprite2D

var is_active_player = false
var movement_input_disabled = false # disables the movement inputs when at true
var can_throw = false
var inversed_controls = 1 # set to 1 means normal, set to -1 means inversed

@export var speed = 120
@export var acceleration = 0.7

func _ready():
	active_manager.players.append(self)

func _physics_process(delta):    
	if is_active_player and not movement_input_disabled:
		var horizontal_direction = Input.get_axis("left", "right")
		
		if horizontal_direction != 0:
			sprite.flip_h = (horizontal_direction == -1)
			sprite.play("side")
		elif horizontal_direction == 0 and sprite.animation == "side":
			sprite.stop()
		
		var vertical_direction = Input.get_axis("up", "down")
		
		if vertical_direction > 0:
			sprite.play("down")
		elif vertical_direction < 0:
			sprite.play("up")
		elif vertical_direction == 0 and (sprite.animation == "down" or sprite.animation == "up"):
			sprite.stop()
		
		velocity.x = lerp(velocity.x, horizontal_direction * speed * inversed_controls, acceleration)		
		velocity.y = lerp(velocity.y, vertical_direction * (speed-20) * inversed_controls, acceleration)
		
		move_and_slide()
	
	return

func _input(event):	
	if Input.is_action_just_pressed("throw") and is_active_player and can_throw and not movement_input_disabled:
		_throw_bomb()

func _throw_bomb():
	movement_input_disabled = true
	sprite.play("throwing")

# when the animation is done you switch characters and you enable the input to be treated again
func _on_animated_sprite_2d_animation_finished() -> void:
	if movement_input_disabled :
		movement_input_disabled = false
		active_manager.get_closest_character()
	
	return
