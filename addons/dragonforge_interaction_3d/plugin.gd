@tool
extends EditorPlugin


const AUTOLOAD_INTERACTION = "Interaction"


func _enter_tree() -> void:
	add_autoload_singleton(AUTOLOAD_INTERACTION, "res://addons/dragonforge_dev_interaction_component/utilities/interaction.tscn")
	add_custom_type("InteractionComponent3D", "Node", preload("res://addons/dragonforge_dev_interaction_component/interaction_component_3d.gd"), preload("res://addons/dragonforge_dev_interaction_component/assets/interaction_gear_3d.svg"))
	add_custom_type("InteractionArea3D", "Area3D", preload("res://addons/dragonforge_dev_interaction_component/interaction_component_3d.gd"), preload("res://addons/dragonforge_dev_interaction_component/assets/interaction-gear.svg"))


func _exit_tree() -> void:
	remove_autoload_singleton(AUTOLOAD_INTERACTION)
	remove_custom_type("InteractionComponent3D")
	remove_custom_type("InteractionArea3D")
