class_name Table
extends Control

@export var project_1: ProjectFolderInteractible
@export var project_2: ProjectFolderInteractible
@export var project_3: ProjectFolderInteractible

func set_projects(projects: Array[Project]) -> void:
	project_1.setup(1, projects[0])
	project_2.setup(2, projects[1])
	project_3.setup(3, projects[2])

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
