extends Area3D
@onready var audio_stream_player: AudioStreamPlayer = $AudioStreamPlayer


func _on_area_3d_body_entered(body: Node3D) -> void:
	if body is Player:
		audio_stream_player.play()
		visible = false
		var hud = get_tree().get_first_node_in_group("hud")

		# this is a little fragile but I'm not sure how else to accomplish this
		if self.get_child(0).name == "star_yellow2":
			hud.add_star()
		elif self.get_child(0).name == "heart_red2":
			hud.add_heart()


func _on_audio_stream_player_finished() -> void:
	queue_free()
