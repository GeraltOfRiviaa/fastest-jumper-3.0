
class_name WallJumping extends PlayerState


func enter(_previous_state_path: String, _data := {}) -> void:
	
	player.velocity.x = -player.wall_push_force
	player.velocity.y = -player.wall_jump_strength
	player.animated_sprite_2d.play("jump")

func handle_input(_event: InputEvent) -> void:
	if Input.is_action_just_pressed("up"):
		finished.emit(DOUBLE_JUMPING)
	
func physics_update(delta: float) -> void:
	player.look_direction = Input.get_axis("left", "right")
	player.velocity.x = player.speed * player.look_direction * 0.5
	player.velocity.y += player.gravity * delta
	player.move_and_slide()
	switch_animation()

	if player.velocity.y >= 0:
		finished.emit(FALLING)
