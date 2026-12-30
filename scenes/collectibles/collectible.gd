extends Area3D

@onready var audio_stream_player: AudioStreamPlayer = $AudioStreamPlayer

signal plus_one


func _on_area_3d_body_entered(body: Node3D) -> void:
	if body is Player:
		audio_stream_player.play()
		visible = false
		plus_one.emit()


func _on_audio_stream_player_finished() -> void:
	queue_free()
