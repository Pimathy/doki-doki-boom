extends CharacterBody2D

@onready var active_manager = get_parent() #the thing that says which character should move
var is_active_player = false

@onready var animated_sprite = $AnimatedSprite2D

@export var speed = 200
@export var acceleration = 0.2
@export var inversed_controls = 1 # set to 1 means normal, set to -1 means inversed

func _ready():
	active_manager.players.append(self)

func _physics_process(delta):    
	if is_active_player:
		var direction_horizontale = Input.get_axis("left", "right")
		var direction_verticale = Input.get_axis("up", "down")
		
		velocity.x = lerp(velocity.x, direction_horizontale * speed * inversed_controls, acceleration)
		velocity.y = lerp(velocity.y, direction_verticale * speed * inversed_controls, acceleration)
		move_and_slide()
	
	else:
		return
