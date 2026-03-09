
class_name PlayerRun extends PlayerState


func enter(_previous_state_path: String, _data := {}) -> void:
	player.animated_sprite_2d.play("run")

func physics_update(delta: float) -> void:
	player.look_direction = Input.get_axis("left", "right")
	player.velocity.x = player.speed * player.look_direction
	player.velocity.y += player.gravity * delta
	player.move_and_slide()
	switch_animation()

	if not player.is_on_floor():
		finished.emit(FALLING)
	elif Input.is_action_just_pressed("up"):
		finished.emit(JUMPING)
	elif is_equal_approx(player.look_direction, 0.0):
		finished.emit(IDLE)
