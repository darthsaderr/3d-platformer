extends MarginContainer
@onready var stars_label: Label = $VBoxContainer/StarsLabel
@onready var hearts_label: Label = $VBoxContainer/HeartsLabel
@onready var health_bar: ProgressBar = $HBoxContainer/HealthBar


func _ready() -> void:
	Globals.player.health_changed.connect(update_health_bar)


func add_star() -> void:
	Globals.player.stars += 1
	Globals.player.heal()
	stars_label.text = "Stars: " + str(Globals.player.stars)


func add_heart() -> void:
	Globals.player.hearts += 1
	hearts_label.text = "Hearts: " + str(Globals.player.hearts)


func update_health_bar() -> void:
	health_bar.value = Globals.player.current_health
