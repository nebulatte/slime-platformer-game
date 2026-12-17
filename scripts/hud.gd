extends CanvasLayer

@onready var health_label: Label = $HealthLabel
@onready var score_label: Label = $ScoreLabel
@onready var hearts: AnimatedSprite2D = $Hearts

func _ready() -> void:
	visible = false
	ScoreManager.score_changed.connect(change_display_score)
	Global.player_registered.connect(on_player_registered)
	print(health_label, " | ", score_label)
	if is_instance_valid(Global.player):
		on_player_registered(Global.player)

func on_player_registered(player: Player):
	Global.player.health.health_changed.connect(change_display_hearts)
	Global.player.health.health_changed.connect(change_display_health)
	change_display_health(player.health.current_health, player.health.max_health)
	change_display_hearts(player.health.current_health, player.health.max_health)

func change_display_health(current_health: int, max_health: int):
	health_label.text = "Health: %d / %d" % [current_health, max_health]

func change_display_score(score: int, max_score: int):
	score_label.text = "%d / %d" % [score, max_score]

func change_display_hearts(current_health: int, max_health: int):
	if current_health == 3:
		print("hearts are 3")
		hearts.play("three")
	if current_health == 2:
		print("hearts are 2")
		hearts.play("two")
	if current_health == 1:
		hearts.play("one")
	if current_health == 0:
		hearts.play("zero")

func _on_texture_button_pressed() -> void:
	Global.show_pause_menu()
