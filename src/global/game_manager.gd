extends Node

signal game_over
signal game_finished

const total_cycles: int = 5
var current_cycle: int = 1

var all_projects: GlobalProjectContainer = preload("res://resources/all_projects.tres")

var accepted_projects: Array[Project] = []
var active_projects: Array[Project] = []

var next_news_cycle: Array[NewsStory] = []

func _ready() -> void:
    Input.set_custom_mouse_cursor(Cursors.ARROW)
    active_projects.append(load("uid://iko35q7026ba"))
    active_projects.append(load("uid://ch2oplonlt4sf"))


func accept_project(project: Project) -> void:
    accepted_projects.append(project)

func process_end_of_day() -> void:
    process_active_projects()
    process_accepted_projects()
    if PlayerState.check_game_over():
        game_over.emit()
    else:
        if current_cycle > total_cycles:
            game_finished.emit()
        else:
            current_cycle += 1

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
    var stores = next_news_cycle
    next_news_cycle = []
    return stores