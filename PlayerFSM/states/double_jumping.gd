class_name DoubleJumping extends PlayerState


func enter(_previous_state_path: String, _data := {}) -> void:
	if !player.double_jumped:
		player.velocity.y = -player.jump_strength
		player.animated_sprite_2d.play("double_jump")
		player.jump_count += 1
		player.double_jumped = true
	
func physics_update(delta: float) -> void:
	player.look_direction = Input.get_axis("left", "right")
	player.velocity.x = player.speed * player.look_direction
	player.velocity.y += player.gravity * delta
	player.move_and_slide()
	switch_animation()

	if player.velocity.y >= 0:
		finished.emit(FALLING)
