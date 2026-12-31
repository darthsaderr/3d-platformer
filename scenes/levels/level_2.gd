extends Node3D


func _ready() -> void:
	Globals.player.spawn()


func _on_world_boundary_body_entered(body: Node3D) -> void:
	if body is Player:
		print("Fell off world!")
		get_tree().reload_current_scene()
