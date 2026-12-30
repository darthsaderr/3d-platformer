class_name AddHeart
extends Node3D


func on_plus_one() -> void:
	var hud = get_tree().get_first_node_in_group("hud")
	hud.add_heart()
