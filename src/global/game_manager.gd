extends Node

const total_cycles: int = 5
var current_cycle: int = 1

var all_projects: GlobalProjectContainer = preload("res://resources/all_projects.tres")

var accepted_projects: Array[Project] = []
var active_projects: Array[Project] = []

var next_news_cycle: Array[NewsStory] = []

var game_over: bool = false

func _ready() -> void:
    Input.set_custom_mouse_cursor(Cursors.ARROW)
    # active_projects.append(load("uid://dixqfehkl3fvp"))
    # active_projects.append(load("uid://domqbtgboq3iw"))


func accept_project(project: Project) -> void:
    accepted_projects.append(project)

func process_end_of_day() -> void:
    process_active_projects()
    process_accepted_projects()

    if PlayerState.check_game_over():
        game_lose()
    else:
        if current_cycle > total_cycles:
            game_win()
        else:
            current_cycle += 1
            get_tree().change_scene_to_file("uid://bexwupb4a5ghp") # Change scene to news_montage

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
    var stories = next_news_cycle
    next_news_cycle = []
    stories.push_front(load("uid://bv047p3tjrss4")) # Load news_intro
    stories.push_back(load("uid://bfo5ulxrdytqt")) # Load news_outro
    return stories

func game_lose() -> void:
    game_over = true
    next_news_cycle = [load("uid://dqp1bw4eru5ss")] # Load game_lose news story
    get_tree().change_scene_to_file("uid://bexwupb4a5ghp") # Change scene to news_montage

func game_win() -> void:
    game_over = true
    next_news_cycle = [load("uid://dxooli4p5n2o2")] # Load game_win news story
    get_tree().change_scene_to_file("uid://bexwupb4a5ghp") # Change scene to news_montage

func cleanup() -> void:
    accepted_projects = []
    active_projects = []
    next_news_cycle = []
    current_cycle = 1
    game_over = false

    push_warning("TODO: Reset player state as well. Need to figure out default values first.")

    get_tree().change_scene_to_file("uid://dyktu1bwqygp5") # Change scene to main_menu