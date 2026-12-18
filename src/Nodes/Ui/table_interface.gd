class_name TableInterface
extends Control

const BRIEFCASE_TAB_SCENE: PackedScene = preload("uid://bc2nvop1kwley")

@export var project_1: ProjectFolderInteractible
@export var project_2: ProjectFolderInteractible
@export var project_3: ProjectFolderInteractible
@export var tabs_container: HBoxContainer

func _ready() -> void:
	var projects: Array[Project] = GameManager.active_projects
	for p in projects: 
		var new_tab: Control = BRIEFCASE_TAB_SCENE.instantiate()
		new_tab.set_title(p.project_short_name)
		tabs_container.add_child(new_tab)


func set_projects(projects: Array[Project]) -> void:
	project_1.setup(1, projects[0])
	project_2.setup(2, projects[1])
	project_3.setup(3, projects[2])
