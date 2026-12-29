extends Area3D
@onready var audio_stream_player: AudioStreamPlayer = $AudioStreamPlayer


func _on_area_3d_body_entered(body: Node3D) -> void:
	if body is Player:
		audio_stream_player.play()
		#var bal = get_tree().get_first_node_in_group("balance")
		#body.coins += 1
		#bal.text = "coins: " + str(body.coins)


func _on_audio_stream_player_finished() -> void:
	queue_free()
