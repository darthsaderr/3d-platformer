extends Node3D


func _on_world_boundary_body_entered(_body: Node3D) -> void:
	if _body is Player:
		get_tree().reload_current_scene.call_deferred()
