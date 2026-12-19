extends Node2D

@export var table: TableInterface

func _ready() -> void:
	var todays_projects := GameManager.all_projects.get_projects_for_cycle(GameManager.current_cycle)
	table.set_projects(todays_projects)
	GlobalEvents.bgm_started.emit()


func _on_day_finished() -> void:
	GameManager.process_end_of_day()
	get_tree().change_scene_to_file("uid://bexwupb4a5ghp")