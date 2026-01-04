## This must be the child of a StaticBody3D to work.
class_name InteractionComponent3D extends Node


## Verb to be shown to the user when the item to which this is
## attached has focus.
@export var interaction_verb: String = "Use"
## A custom highlight material to use when this object has focus.
## Leaving this blank will use the default highlight material.
@export var custom_highlight_material: Material


var root_node: Node
var static_bodies = null


func _ready() -> void:
	root_node = self.get_parent()
	if root_node is StaticBody3D:
		root_node.mouse_entered.connect(_on_mouse_entered)
		root_node.mouse_exited.connect( _on_mouse_exited)
	else:
		static_bodies = root_node.find_children("*", "StaticBody3D")
		for node in static_bodies:
			node.mouse_entered.connect(_on_mouse_entered)
			node.mouse_exited.connect( _on_mouse_exited)


func _on_mouse_entered() -> void:
	Interaction.focused.emit(root_node, custom_highlight_material)


func _on_mouse_exited() -> void:
	Interaction.unfocused.emit(root_node)
