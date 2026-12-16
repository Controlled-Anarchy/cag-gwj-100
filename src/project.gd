class_name Project
extends Resource

@export var project_name: String
@export var project_short_name: String
@export_multiline var project_description: String
@export var initial_cost: int
@export var reoccuring_cost: int

@export_category("Initial Rewards")
@export var initial_money: int
@export var initial_defense: int
@export var initial_logistics: int
@export var initial_popularity: int

@export_category("Reoccuring Rewards")
@export var rec_money: int
@export var rec_defense: int
@export var rec_logistics: int
@export var rec_popularity: int

@export_category("Linked Data")
@export var news_stories: Array[NewsStory]

func process_initial_cost():
    PlayerState.update_values(-initial_cost, 0, 0, 0)

func process_reoccuring_cost():
    PlayerState.update_values(-reoccuring_cost, 0, 0, 0)

func process_initial_rewards():
    PlayerState.update_values(initial_money, initial_defense, initial_logistics, initial_popularity)

func process_reoccuring_rewards():
    PlayerState.update_values(rec_money, rec_defense, rec_logistics, rec_popularity)