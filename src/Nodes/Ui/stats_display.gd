extends VBoxContainer

@export var year_label: Label
@export var money_label: Label
@export var defense_label: Label
@export var logistics_label: Label
@export var popularity_label: Label


func _ready() -> void:
	PlayerState.stats_updated.connect(_on_stats_updated)
	GameManager.new_cycle_started.connect(_on_cycle_started)


func _on_cycle_started() -> void:
	year_label.text = "Year %s" % str(GameManager.current_cycle)


func _on_stats_updated() -> void:
	money_label.text = "$%s" % str(PlayerState.money)
	defense_label.text = str(PlayerState.defense)
	logistics_label.text = str(PlayerState.logistics)
	popularity_label.text = str(PlayerState.popularity)
