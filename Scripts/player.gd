
extends CharacterBody2D

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
var active_state := PlayerIdle.new()


func input(event) -> void:
	active_state.input(event)

func update(delta) -> void:
	active_state.update(delta)

func _physics_process(delta: float) -> void:

	if not is_on_floor():
		velocity += get_gravity() * delta
	
#--------------------
#     AIMATIONS
#--------------------


#--------------------
#     MOVEMENT
#--------------------


## Makes the player jump
#func jump() -> void:
	#jump_count += 1
	#velocity.y = JUMP_VELOCITY
#
###Makes the player run in a direction
###direction: int = 1 or -1
#func run(direction: int) -> void:
	#velocity.x = direction * SPEED
	#
### Stops the player from sliding when keys are not pressed
#func stop() -> void:
	#velocity.x = move_toward(velocity.x, 0, SPEED)
### Makes the player jump from a wall
#func wall_jump(direction: int) -> void:
	#jump_count += 1
	#velocity.y = JUMP_VELOCITY
	#velocity.x = -direction * WALL_JUMP_PUSH_FORCE
	#
### Handles player sliding on a wall 	
#func wall_slide() -> void:
	#velocity.y *= 0.75
	#jump_count = 0
### Changes the direction the player is facing.
### Set 1 for left, set -1 for right
#func change_directions(direction: int) -> void:
#
	#if direction == 1:
		#animated_sprite_2d.flip_h = false
	#elif direction == -1:
		#animated_sprite_2d.flip_h = true
		#
