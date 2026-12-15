extends CanvasLayer

@onready var health_label: Label = $HealthLabel
@onready var score_label: Label = $ScoreLabel

func _ready() -> void:
	ScoreManager.score_changed.connect(change_display_score)
	Global.player_registered.connect(on_player_registered)
	print(health_label, " | ", score_label)
	if is_instance_valid(Global.player):
		on_player_registered(Global.player)

func on_player_registered(player: Player):
	Global.player.health.health_changed.connect(change_display_health)
	change_display_health(player.health.current_health, player.health.max_health)
	change_display_score(0, ScoreManager.max_score)

func change_display_health(current_health: int, max_health: int):
	health_label.text = "Health: %d / %d" % [current_health, max_health]

func change_display_score(score: int, max_score: int):
	score_label.text = "Coins: %d / %d" % [score, max_score]
