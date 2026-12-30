extends MarginContainer
@onready var stars_label: Label = $VBoxContainer/StarsLabel
@onready var hearts_label: Label = $VBoxContainer/HeartsLabel

@export var player: Player


func add_star() -> void:
	player.stars += 1
	stars_label.text = "Stars: " + str(player.stars)


func add_heart() -> void:
	player.hearts += 1
	hearts_label.text = "Hearts: " + str(player.hearts)
