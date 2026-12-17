extends Node2D

@export var table: Table

var all_projects: GlobalProjectContainer = preload("res://resources/all_projects.tres")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var todays_projects := all_projects.projects[GameManager.current_cycle-1].projects
	table.set_projects(todays_projects)



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
