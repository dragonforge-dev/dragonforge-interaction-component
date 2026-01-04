extends Node3D

var occupant: Node = null

func interact() -> void:
	if not occupant:
		occupant = Interaction.get_actor()
		occupant.enter_chair(self)
	else:
		occupant.leave_chair(self)
		occupant = null
