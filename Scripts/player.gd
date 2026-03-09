
class_name Player extends CharacterBody2D

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
var active_state := PlayerIdle.new()

@export var speed := 500.0
@export var gravity := 4000.0
@export var jump_strength := 1800.0
@export var wall_jump_strength := 1000.0
@export var wall_push_force := 1800.0

var jump_count = 0
var double_jumped = false

var look_direction := 1.0

func _process(delta: float) -> void:
	if is_on_floor():
		jump_count = 0
		double_jumped = false
	elif is_on_wall():
		double_jumped = false
