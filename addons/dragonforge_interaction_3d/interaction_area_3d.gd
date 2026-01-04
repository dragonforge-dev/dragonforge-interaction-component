class_name InteractionArea3D extends Area3D


## Verb to be shown to the user when the item to which this is
## attached has focus.
@export var interaction_verb: String = "Use"
## A custom highlight material to use when this object has focus.
## Leaving this blank will use the default highlight material.
@export var custom_highlight_material: Material


var root_node: Node


func _ready() -> void:
	root_node = self.get_parent()
	self.body_entered.connect(_on_body_entered)
	self.body_exited.connect(_on_body_exited)


func _on_body_entered(body: Node3D) -> void:
	print("Area3D Entered")
	Interaction.focused.emit(root_node, custom_highlight_material)


func _on_body_exited(body: Node3D) -> void:
	print("Area3D Exited")
	Interaction.unfocused.emit(root_node)
