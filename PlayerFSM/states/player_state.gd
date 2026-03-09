class_name PlayerState extends State

const IDLE = "Idle"
const RUNNING = "Running"
const JUMPING = "Jumping"
const FALLING = "Falling"
const DOUBLE_JUMPING = "DoubleJumping"
const WALL_SLIDING = "WallSliding"
const WALL_JUMPING = "WallJumping"

var player: Player


func _ready() -> void:
	await owner.ready
	player = owner as Player
	assert(player != null, "The PlayerState state type must be used only in the player scene. It needs the owner to be a Player node.")

func switch_animation():
	var input_direction_x := Input.get_axis("left", "right")
	if input_direction_x == 1:
		player.animated_sprite_2d.flip_h = false
	else:
		player.animated_sprite_2d.flip_h = true
