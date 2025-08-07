extends CharacterBody2D

@onready var active_manager = get_parent() #the thing that says which character should move
var is_active_player = false
var movement_input_disabled = false # disables the movement inputs when at true

@export var speed = 150
@export var acceleration = 0.5
@export var inversed_controls = 1 # set to 1 means normal, set to -1 means inversed

func _ready():
	active_manager.players.append(self)

func _physics_process(delta):    
	if is_active_player and not movement_input_disabled:
		var horizontal_direction = Input.get_axis("left", "right")
		var vertical_direction = Input.get_axis("up", "down")
		
		velocity.x = lerp(velocity.x, horizontal_direction * speed * inversed_controls, acceleration)
		velocity.y = lerp(velocity.y, vertical_direction * speed * inversed_controls, acceleration)
		move_and_slide()
	
	return

func _input(event):	
	if Input.is_action_just_pressed("throw") and is_active_player and active_manager.can_throw() and not movement_input_disabled:
		_throw_bomb()

func _throw_bomb():
	movement_input_disabled = true
	$AnimatedSprite2D.play("throwing")

# when the animation is done you switch characters and you enable the input to be treated again
func _on_animated_sprite_2d_animation_finished() -> void:
	movement_input_disabled = false
	active_manager.get_closest_character()
