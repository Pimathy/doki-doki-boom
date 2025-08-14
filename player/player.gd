extends CharacterBody2D

@onready var active_manager = get_parent() #the thing that says which character should move
@onready var sprite = $AnimatedSprite2D

var is_active_player = false # is what says which character is controlled
var movement_input_disabled = false # disables the movement inputs when at true
var holds_bomb = false # decides which animation is played
var can_throw = false # has to be in a throwing zone and hold the bomb
var inversed_controls = 1 # set to 1 means normal, set to -1 means inversed
var throw_offset = Vector2.ZERO
var direction = null

var horizontal_direction = 0
var vertical_direction = 0


@export var speed = 110
@export var acceleration = 0.8

func _ready():
	holds_bomb = false
	can_throw = false
	sprite.play("down")

func _physics_process(_delta):
	if movement_input_disabled:
		sprite.position = throw_offset
	else:
		sprite.position = Vector2.ZERO
	
	if is_active_player and not movement_input_disabled and not Input.is_action_just_pressed("throw"):
		update_animation()
		if not $Walk.playing and (Input.is_action_just_pressed("down") or Input.is_action_just_pressed("up") or Input.is_action_just_pressed("right") or Input.is_action_just_pressed("left")):
			$Walk.play()
		horizontal_direction = Input.get_axis("left", "right")
		vertical_direction = Input.get_axis("up", "down")
		
		velocity.x = lerp(velocity.x, horizontal_direction * speed * inversed_controls, acceleration)		
		velocity.y = lerp(velocity.y, vertical_direction * (speed-20) * inversed_controls, acceleration)
		
		# Try to fix diagonal speed
		if velocity.length() > 0: 
			velocity.normalized()
		
		move_and_slide()
	
	# Animation plays if you are not the playable character and the party is not won
	elif not is_active_player and not sprite.animation == "happy":
		sprite.play("idle")

func _input(_event: InputEvent) -> void:
	if Input.is_action_just_pressed("drop") and holds_bomb:
		can_throw = false
		holds_bomb = false
		$Walk.stop()
		$Drop.play()
		get_parent().get_parent().drop_bomb()
		
	if Input.is_action_just_pressed("throw") and is_active_player and holds_bomb and can_throw and not movement_input_disabled and direction:
		$Walk.stop()
		can_throw = false
		holds_bomb = false
		_throw_bomb()

func update_animation():
	if holds_bomb:
		if sprite.flip_h: # Disables the flip that happens when you pick up the bomb
			sprite.flip_h = false
		
		if inversed_controls == -1:
			if horizontal_direction != 0: # Moving left or right
				if horizontal_direction < 0:
					sprite.play("right_bomb")
				else:
					sprite.play("left_bomb")
			elif vertical_direction != 0: # Moving up and down
				if vertical_direction > 0:
					sprite.play("up_bomb")
				else:
					sprite.play("down_bomb")
			else: # If you don't move
				if sprite.animation in ["down_bomb", "up_bomb", "left_bomb", "right_bomb"]:
					$Walk.stop()
					sprite.stop()
		else:
			if horizontal_direction != 0: # Moving left or right
				if horizontal_direction < 0:
					sprite.play("left_bomb")
				else:
					sprite.play("right_bomb")
			elif vertical_direction != 0: # Moving up and down
				if vertical_direction > 0:
					sprite.play("down_bomb")
				else:
					sprite.play("up_bomb")
			else: # If you don't move
				if sprite.animation in ["down_bomb", "up_bomb", "left_bomb", "right_bomb"]:
					$Walk.stop()
					sprite.stop()
	
	else:	
		if inversed_controls == -1:
			if horizontal_direction != 0: # Moving left or right
				if horizontal_direction < 0:
					sprite.flip_h = false
					sprite.play("side")
				else:
					sprite.flip_h = true
					sprite.play("side")
			elif vertical_direction != 0: # Moving up and down
			
				if vertical_direction > 0:
					sprite.play("up")
				else:
					sprite.play("down")
		else:
			if horizontal_direction != 0: # Moving left or right
				if horizontal_direction < 0:
					sprite.flip_h = true
					sprite.play("side")
				else:
					sprite.flip_h = false
					sprite.play("side")
			elif vertical_direction != 0: # Moving up and down
			
				if vertical_direction > 0:
					sprite.play("down")
				else:
					sprite.play("up")
			
		
		if vertical_direction == 0 and horizontal_direction == 0:
			$Walk.stop()
			sprite.play("idle")



func _throw_bomb():
	
	if direction:
		movement_input_disabled = true # makes sure you can't move while the throwing happens
		sprite.stop()

	# Gets the direction you're throwing towards
	# The direction is the parent node of the throwing zone
	if direction == %Down:
		sprite.play("throwing_down")
		throw_offset = Vector2(0, 9)
		$Throw.play()
	elif direction == %Up:
		throw_offset = Vector2(0, -39)
		sprite.play("throwing_up")
		$Throw.play()
	elif direction == %Left:
		sprite.flip_h = true
		throw_offset = Vector2(-31, -16)
		sprite.play("throwing_side")
		$Throw.play()
	elif direction == %Right:
		throw_offset = Vector2(31, -16)
		sprite.play("throwing_side")
		$Throw.play()
	elif direction == %Trashcan: # If the parent is the trashcan node it means it's the end of the level
		$Trashcan.play()
		active_manager.play_end()
	
	

# when the animation is done you switch characters and you enable the input to be treated again
## this activates when the "throwing" animations end
func _on_animated_sprite_2d_animation_finished() -> void:
	if movement_input_disabled :
		throw_offset = Vector2.ZERO
		movement_input_disabled = false 
		active_manager.get_closest_character() 
	
	return


func _on_trashcan_finished() -> void:
	get_parent().get_parent().get_parent().get_node("Victory").get_node("AudioStreamPlayer").play()
	get_tree().paused = true
	get_parent().get_parent().get_parent().victory()
