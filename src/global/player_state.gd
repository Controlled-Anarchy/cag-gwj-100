extends Node

var money: int = 50000
var defense: int = 50
var logistics: int = 50
var popularity: int = 50

func update_values(money: int, defense: int, logistics: int, popularity: int) -> void:
    self.money += money
    self.defense += defense
    self.logistics += logistics
    self.popularity += popularity

func check_game_over() -> bool:
    return money <= 0 or defense <= 0 or logistics <= 0 or popularity <= 0