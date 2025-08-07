extends CharacterBody2D

@onready var active_manager = get_parent() #the thing that says which character should move
var is_active_player = false
var input_disabled = false

@export var speed = 150
@export var acceleration = 0.5
@export var inversed_controls = 1 # set to 1 means normal, set to -1 means inversed

func _ready():
	active_manager.players.append(self)

func _physics_process(delta):    
	if is_active_player and not input_disabled:
		var direction_horizontale = Input.get_axis("left", "right")
		var direction_verticale = Input.get_axis("up", "down")
		
		velocity.x = lerp(velocity.x, direction_horizontale * speed * inversed_controls, acceleration)
		velocity.y = lerp(velocity.y, direction_verticale * speed * inversed_controls, acceleration)
		move_and_slide()
	
	return

func _input(event):	
	if Input.is_action_just_pressed("throw") and is_active_player and active_manager.can_throw() and not input_disabled:
		_throw_bomb()

func _throw_bomb():
	input_disabled = true
	$AnimatedSprite2D.play("throwing")


func _on_animated_sprite_2d_animation_finished() -> void:
	active_manager.get_closest_character()
	input_disabled = false
