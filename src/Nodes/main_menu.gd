extends Control

@export var start_game: Button

var fade_out_tween: Tween

func _ready() -> void:
	start_game.pressed.connect(_on_pressed)


func _on_pressed() -> void:
	fade_out_tween = create_tween()
	fade_out_tween.tween_property(self, "modulate", Color(Color.WHITE, 0.0), 0.75)
	await fade_out_tween.finished
	GlobalEvents.ui_element_removed.emit()