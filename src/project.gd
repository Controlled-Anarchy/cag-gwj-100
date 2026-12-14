class_name Project
extends Resource

@export var project_name: String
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