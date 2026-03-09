
class_name PlayerJump extends PlayerState

func enter(_previous_state_path: String, _data := {}) -> void:
	if player.jump_count < 1:
		player.velocity.y = -player.jump_strength
		player.animated_sprite_2d.play("jump")
		player.jump_count += 1
	
func handle_input(_event: InputEvent) -> void:
	if player.jump_count < 2:
		print(player.jump_count)
		if Input.is_action_just_pressed("up"):
			finished.emit(DOUBLE_JUMPING)
		

func physics_update(delta: float) -> void:
	player.look_direction = Input.get_axis("left", "right")
	player.velocity.x = player.speed * player.look_direction
	player.velocity.y += player.gravity * delta
	player.move_and_slide()
	switch_animation()

	if player.velocity.y >= 0:
		finished.emit(FALLING)
	
	if player.is_on_wall():
		finished.emit(WALL_SLIDING)
