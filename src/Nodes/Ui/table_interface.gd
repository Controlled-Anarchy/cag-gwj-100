extends Control

const BRIEFCASE_TAB_SCENE: PackedScene = preload("uid://bc2nvop1kwley")

@export var tabs_container: HBoxContainer


func _ready() -> void:
	var projects: Array[Project] = GameManager.active_projects
	for p in projects: 
		var new_tab: Control = BRIEFCASE_TAB_SCENE.instantiate()
		new_tab.set_title(p.project_short_name)
		tabs_container.add_child(new_tab)