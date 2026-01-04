extends Node3D


@onready var animation_player: AnimationPlayer = $AnimationPlayer


var is_open = false


func interact() -> void:
	if is_open:
		animation_player.play("close")
		is_open = false
	else:
		animation_player.play("open")
		is_open = true
