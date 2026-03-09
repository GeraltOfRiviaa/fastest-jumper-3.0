class_name WallSliding extends PlayerState


func enter(_previous_state_path: String, _data := {}) -> void:
	player.velocity.y = player.speed * 0.25
	player.animated_sprite_2d.play("wall_slide")
	
func handle_input(_event: InputEvent) -> void:
	var input_direction_x := Input.get_axis("left", "right")
	if Input.is_action_just_pressed("up"):
		player.velocity.x += 50 * input_direction_x
		finished.emit(WALL_JUMPING)
	
func physics_update(delta: float) -> void:
	player.look_direction = Input.get_axis("left", "right")
	player.velocity.x = player.speed * player.look_direction
	
	player.move_and_slide()
	
	if player.is_on_floor():
		if is_equal_approx(player.look_direction, 0.0):
			finished.emit(IDLE)
		else:
			finished.emit(RUNNING)
	
	if not player.is_on_wall():
		finished.emit(FALLING)
