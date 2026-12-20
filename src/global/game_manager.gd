extends Node

signal new_cycle_started
signal projects_updated

const total_cycles: int = 3
var current_cycle: int = 1

var all_projects: GlobalProjectContainer = preload("res://resources/all_projects.tres")

var core_news: CoreNews = preload("res://resources/news_stories/core/cores.tres")

var accepted_projects: Array[Project] = []
var active_projects: Array[Project] = []

var next_news_cycle: Array[NewsStory] = []

var game_over: bool = false

func _ready() -> void:
	Input.set_custom_mouse_cursor(Cursors.ARROW)


func start_new_game() -> void:
	cleanup()
	PlayerState.set_initial_values()
	new_cycle_started.emit()


func start_new_cycle() -> void:
	new_cycle_started.emit()


func accept_project(project: Project) -> void:
	if is_project_accepted(project):
		return
	PlayerState.update_values(project.initial_money, 0, 0, project.money_per_supporter)
	accepted_projects.append(project)
	projects_updated.emit()


func is_project_accepted(project: Project) -> bool:
	return accepted_projects.has(project)


func process_end_of_day() -> void:
	process_active_projects()
	process_accepted_projects()
	PlayerState.add_money_per_supporter()

	if PlayerState.check_game_over():
		game_lose()
	else:
		if current_cycle + 1 == total_cycles:
			game_win()
		else:
			current_cycle += 1
			# Change scene to news_montage
			var news: Control = load("res://Scenes/Game/news_montage.tscn").instantiate()
			# print(news)
			GlobalEvents.ui_element_dispatched.emit(news) # Change scene to news_montage

func process_active_projects() -> void:
	for project in active_projects:
		project.process_reoccuring_rewards()

func process_accepted_projects() -> void:
	for project in accepted_projects:
		project.process_initial_rewards()
		project.process_reoccuring_rewards()

		for news_story in project.news_stories:
			next_news_cycle.append(news_story)

		active_projects.append(project)

	accepted_projects = []

	# Randomize news stories for a bit of flare
	next_news_cycle.shuffle()

## Get the queued news stories and destroy the queue. 
func get_queued_news_stories() -> Array[NewsStory]:
	var stories = next_news_cycle.duplicate_deep()
	next_news_cycle = []
	stories.push_front(core_news.intro) # Load news_intro
	stories.push_back(core_news.outro) # Load news_outro
	return stories

func game_lose() -> void:
	game_over = true
	next_news_cycle = [core_news.game_lose] # Load game_lose news story
	GlobalEvents.ui_element_dispatched.emit(load("res://Scenes/Game/news_montage.tscn").instantiate()) # Change scene to news_montage 
	await get_tree().create_timer(5.0).timeout
	get_tree().change_scene_to_file("uid://etll6jq6as05")

func game_win() -> void:
	game_over = true
	next_news_cycle = [core_news.game_win] # Load game_win news story
	GlobalEvents.ui_element_dispatched.emit(load("res://Scenes/Game/news_montage.tscn").instantiate()) # Change scene to news_montage
	await get_tree().create_timer(5.0).timeout
	get_tree().change_scene_to_file("uid://etll6jq6as05")

func cleanup() -> void:
	accepted_projects = []
	active_projects = []
	next_news_cycle = []
	current_cycle = 1
	game_over = false

	push_warning("TODO: Reset player state as well. Need to figure out default values first.")

	# get_tree().change_scene_to_file("uid://dyktu1bwqygp5") # Change scene to main_menu
