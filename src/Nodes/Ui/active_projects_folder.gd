extends Control

const PROJECT_TAB_SCENE: PackedScene = preload("uid://c43uk1epfaf71")

@export var tabs_container: VBoxContainer
@export var project_sheet: Control
@export var close_button: TextureButton

var projects: Array[Project] = []


func _ready() -> void:
	projects = GameManager.accepted_projects
	var tab_number: int = 0
	for p in projects:
		var new_tab: Control = PROJECT_TAB_SCENE.instantiate()
		new_tab.set_title(p.project_short_name)
		tabs_container.add_child(new_tab)
		new_tab.button.pressed.connect(_on_tab_button_pressed.bind(tab_number))
		tab_number += 1
	project_sheet.setup(projects[0])
	close_button.pressed.connect(_close_element)


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("close_ui"):
		_close_element()


func _on_tab_button_pressed(tab_number: int) -> void:
	project_sheet.setup(projects[tab_number])


func _close_element() -> void:
	GlobalEvents.ui_element_removed.emit()
