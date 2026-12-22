class_name Project
extends Resource

@export var project_name: String
@export var project_short_name: String
@export var cycle_number: int
@export_multiline var project_description: String

@export_category("Initial Cost/Rewards")
@export var initial_money: int
@export var money_per_supporter: int

@export_category("Reoccuring Cost/Rewards")
@export var rec_money: int
@export var rec_defense: int
@export var rec_logistics: int
@export var rec_popularity: int
@export_range(0, 5) var projected_money: int
@export_range(0, 5) var projected_defense: int
@export_range(0, 5) var projected_logistics: int
@export_range(0, 5) var projected_popularity: int


@export_category("Linked Data")
@export var news_stories: Array[NewsStory]
@export var follow_up_projects: Array[Project]

func process_initial_rewards():
    PlayerState.update_values(initial_money, 0, 0, 0)

func process_reoccuring_rewards():
    PlayerState.update_for_new_cycle(rec_money, rec_defense, rec_logistics, rec_popularity)