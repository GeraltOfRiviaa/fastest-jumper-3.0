extends Node

class_name State
@export var entity: CharacterBody2D
func exit() -> void:
	pass

func enter() -> void:
	pass

func update(delta: float) -> State:
	pass

func physics_update(delta: float):
	pass
func input(event):
	pass
