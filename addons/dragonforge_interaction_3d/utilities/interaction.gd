extends Node


signal focused(node: Node, material: Material)
signal unfocused(node: Node)
signal show_interaction_text(text: String)


@export var outline_material_3D: Material
@export var custom_interaction_action_name = "interact"


var mesh_list: Array[Node]
var focused_node: Node
var actor: Node


func _ready() -> void:
	self.focused.connect(_on_focused)
	self.unfocused.connect(_on_unfocused)
	self.show_interaction_text.connect(_on_show_interaction_text)


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed(custom_interaction_action_name):
		if not focused_node:
			return
		if focused_node.has_method("interact"):
			focused_node.interact()
			_remove_highlight(focused_node)
		else:
			print("Interacted with %s which has no defined interact() method." % focused_node)


func _get_interaction_component(node: Node) -> InteractionComponent3D:
	for subnode in node.get_children():
		if subnode is InteractionComponent3D or subnode is InteractionArea3D:
			return subnode
	return null


func _add_highlight(node: Node, material: Material) -> void:
	if not material:
		material = outline_material_3D
	for mesh in mesh_list:
		mesh.material_overlay = material


func _remove_highlight(node: Node) -> void:
	for mesh in mesh_list:
		mesh.material_overlay = null


func _on_focused(node: Node, material: Material) -> void:
	show_interaction_text.emit("%s %s" % [_get_interaction_component(node).interaction_verb, node.name])
	mesh_list = node.find_children("*", "MeshInstance3D")
	_add_highlight(node, material)
	focused_node = node


func _on_unfocused(node: Node) -> void:
	_remove_highlight(node)
	mesh_list.clear()
	focused_node = null


func _on_show_interaction_text(text: String) -> void:
	print(text)


func set_actor(node: Node) -> void:
	actor = node


func get_actor() -> Node:
	return actor
