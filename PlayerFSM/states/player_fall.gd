
class_name PlayerFall extends PlayerState

func enter(_previous_state_path: String, _data := {}) -> void:
	player.animated_sprite_2d.play("fall")
	
func handle_input(_event: InputEvent) -> void:
	if Input.is_action_just_pressed("up"):
		finished.emit(DOUBLE_JUMPING)

func physics_update(delta: float) -> void:
	player.look_direction = Input.get_axis("left", "right")
	player.velocity.x = player.speed * player.look_direction
	player.velocity.y += player.gravity * delta
	player.move_and_slide()
	switch_animation()

	if player.is_on_floor():
		if is_equal_approx(player.look_direction, 0.0):
			finished.emit(IDLE)
		else:
			finished.emit(RUNNING)
	
	if player.is_on_wall():
		finished.emit(WALL_SLIDING)
