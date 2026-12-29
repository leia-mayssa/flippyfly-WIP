extends Control

@onready var score_label = $MarginContainer/VBoxContainer/ScoreLabel
@onready var best_label = $MarginContainer/VBoxContainer/BestLabel

func set_scores(score: int, best: int) -> void:
	score_label.text = "SCORE: " + str(score)
	best_label.text = "BEST: " + str(best)
