extends Node

signal stats_updated

var money: int = 50000
var defense: int = 50
var logistics: int = 20
var popularity: int = 50
var money_per_supporter: int = 100


func set_initial_values() -> void:
    money = 12000
    defense = 50
    logistics = 2
    popularity = 50
    stats_updated.emit()


func update_values(p_money: int, p_defense: int, p_logistics: int, p_popularity: int, p_money_per_supporter: int = 0) -> void:
    self.money += p_money
    self.defense += p_defense
    self.logistics += p_logistics
    self.popularity += p_popularity
    p_money_per_supporter += p_money_per_supporter
    stats_updated.emit()


func update_for_new_cycle(p_money: int, p_defense: int, p_logistics: int, p_popularity: int) -> void:
    money += p_money
    defense += p_defense
    logistics += p_logistics
    popularity += p_popularity
    stats_updated.emit()


func add_money_per_supporter() -> void:
    money += popularity * money_per_supporter
    stats_updated.emit()


func check_game_over() -> bool:
    match GameManager.current_cycle:
        1:
            return money <= 0 or defense <= 100 or logistics <= 100 or popularity <= 1000
        2: 
            return money <= 0 or defense <= 100 or logistics <= 20 or popularity <= 1500
        3:
            return money <= 0 or defense <= 4000 or logistics <= 2200 or popularity <= 2500
    return money <= 0 or defense <= 0 or logistics <= 0 or popularity <= 0