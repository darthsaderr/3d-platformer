extends Area3D

@export var next_level: PackedScene


func on_heart_collected() -> void:
	visible = true


func _on_body_entered(body: Node3D) -> void:
	var new_level = next_level.instantiate()
	var curr_level = get_parent()
	var game = curr_level.get_parent()
	game.add_child(new_level)
	body.position = Vector3(0, 0, 0)
	curr_level.queue_free()
