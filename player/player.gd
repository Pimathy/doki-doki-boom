extends CharacterBody2D

@onready var active_manager = get_parent() #the thing that says which character should move
@onready var sprite = $AnimatedSprite2D

var is_active_player = false
var movement_input_disabled = false # disables the movement inputs when at true
var holds_bomb = false
var can_throw = false
var inversed_controls = 1 # set to 1 means normal, set to -1 means inversed

var direction

@export var speed = 110
@export var acceleration = 0.7

func _ready():
	active_manager.players.append(self)
	sprite.play("down")

func _physics_process(delta):    
	if Input.is_action_just_pressed("drop") and holds_bomb:
		get_parent().get_parent().drop_bomb()
	
	if Input.is_action_just_pressed("throw") and is_active_player and can_throw and not movement_input_disabled:
		_throw_bomb()
		
	if is_active_player and not movement_input_disabled and not Input.is_action_just_pressed("throw"):
		var horizontal_direction = Input.get_axis("left", "right")
		var vertical_direction = Input.get_axis("up", "down")
		
		_update_animation(horizontal_direction, vertical_direction)
				
		velocity.x = lerp(velocity.x, horizontal_direction * speed * inversed_controls, acceleration)		
		velocity.y = lerp(velocity.y, vertical_direction * (speed-20) * inversed_controls, acceleration)
		
		move_and_slide()
	
	elif not is_active_player:
		sprite.play("idle")

func _update_animation(horizontal_direction, vertical_direction):		
	if holds_bomb:
		if horizontal_direction != 0:
			if horizontal_direction < 0 or (horizontal_direction < 0 and vertical_direction != 0):
				sprite.play("left_bomb")
			elif horizontal_direction > 0 or (horizontal_direction > 0 and vertical_direction != 0) :
				sprite.play("right_bomb")
		elif horizontal_direction == 0 and (sprite.animation == "left_bomb" or sprite.animation == "right_bomb"):
			sprite.stop()
		
		if vertical_direction > 0:
			sprite.play("down_bomb")
		elif vertical_direction < 0:
			sprite.play("up_bomb")
		elif vertical_direction == 0 and (sprite.animation == "down_bomb" or sprite.animation == "up_bomb"):
			sprite.stop()
	
	else:
		if horizontal_direction != 0 or (horizontal_direction != 0 and vertical_direction != 0):
			sprite.flip_h = (horizontal_direction == -1)
			sprite.play("side")
		
		if vertical_direction > 0:
			sprite.play("down")
		elif vertical_direction < 0:
			sprite.play("up")
		elif vertical_direction == 0 and (sprite.animation == "down" or sprite.animation == "up"):
			sprite.stop()
		
		if vertical_direction == 0 and horizontal_direction == 0:
			sprite.play("idle")



func _throw_bomb():
	sprite.stop()
	movement_input_disabled = true
	print(direction)
	if direction == %Down:
		sprite.play("throwing_down")
	elif direction == %Up:
		sprite.play("throwing")
	elif direction == %Left:
		sprite.play("throwing")
	elif direction == %Right:
		sprite.play("throwing")
	

# when the animation is done you switch characters and you enable the input to be treated again
func _on_animated_sprite_2d_animation_finished() -> void:
	if movement_input_disabled :
		movement_input_disabled = false
		active_manager.get_closest_character()
	
	return
