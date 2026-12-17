extends Node2D

@export var table: Table

var all_projects: GlobalProjectContainer = preload("res://resources/all_projects.tres")

func _ready() -> void:
	var todays_projects := all_projects.projects[GameManager.current_cycle-1].projects
	table.set_projects(todays_projects)


func _on_day_finished() -> void:
	GameManager.process_end_of_day()
	# todo: transition to news scene