extends Area3D

@export var next_level: PackedScene


func on_heart_collected() -> void:
	visible = true


func _on_body_entered(_body: Node3D) -> void:
	get_tree().change_scene_to_packed(next_level)
	
