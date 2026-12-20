extends Node2D

const SPLASH_SCENE_PATH: String = "uid://c8vtbtxls4him"
const MAIN_MENU_PATH: String = "uid://dyktu1bwqygp5"

@export var table: TableInterface

func _ready() -> void:
	var splash: Control = load(SPLASH_SCENE_PATH).instantiate()
	splash.fade_completed.connect(_on_splash_completed)
	table.set_blur(true)
	GlobalEvents.ui_element_dispatched.emit(splash)


func go_to_main_menu() -> void:
	var main_menu: Control = load(MAIN_MENU_PATH).instantiate()
	main_menu.tree_exited.connect(_on_main_menu_exited_tree)
	GlobalEvents.ui_element_dispatched.emit(main_menu)


func _on_main_menu_exited_tree() -> void:
	table.set_blur(false)
	GameManager.start_new_game()


func _on_splash_completed() -> void:
	GlobalEvents.ui_element_removed.emit()
	GlobalEvents.bgm_started.emit()
	go_to_main_menu()


func _on_day_finished() -> void:
	GameManager.process_end_of_day()
