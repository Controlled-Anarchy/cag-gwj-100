class_name TableInterface
extends Control

const BRIEFCASE_TAB_SCENE: PackedScene = preload("uid://bc2nvop1kwley")
const BLUR_AMOUNT: float = 3.5

@export var project_1: ProjectFolderInteractible
@export var project_2: ProjectFolderInteractible
@export var project_3: ProjectFolderInteractible
@export var tabs_container: HBoxContainer
@export var blur_filter: ColorRect

var blur_tween: Tween


func _ready() -> void:
	GameManager.new_cycle_started.connect(_on_new_cycle_started)


func update_active_projects() -> void:
	var projects: Array[Project] = GameManager.active_projects
	for p in projects:
		var new_tab: Control = BRIEFCASE_TAB_SCENE.instantiate()
		new_tab.set_title(p.project_short_name)
		tabs_container.add_child(new_tab)


func set_projects(projects: Array[Project]) -> void:
	project_1.setup(1, projects[0])
	project_2.setup(2, projects[1])
	project_3.setup(3, projects[2])


func _on_new_cycle_started() -> void:
	update_active_projects()
	var proposed_projects: Array[Project] = GameManager.all_projects.get_projects_for_cycle(GameManager.current_cycle)
	set_projects(proposed_projects)


func set_blur(on: bool) -> void:
	if blur_tween:
		blur_tween.kill()
	blur_tween = blur_filter.create_tween()
	if on:
		blur_tween.tween_method(
				func(value): blur_filter.material.set_shader_parameter("blur", value),
				0.0,
				3.5,
				0.75
		)
	else:
		blur_tween.tween_method(
				func(value): blur_filter.material.set_shader_parameter("blur", value),
				3.5,
				0.0,
				0.75
		)
