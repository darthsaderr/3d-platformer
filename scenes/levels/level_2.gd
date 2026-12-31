extends Node3D


func _ready() -> void:
	Globals.player.spawn()


func _on_world_boundary_body_entered(body: Node3D) -> void:
	if body is Player:
		get_tree().reload_current_scene.call_deferred()
