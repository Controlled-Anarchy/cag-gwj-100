extends PanelContainer

signal fade_completed

var fade_out_tween: Tween


func _ready() -> void:
	await get_tree().create_timer(1.0).timeout
	fade_out_tween = create_tween()
	fade_out_tween.tween_property(self, "modulate", Color.BLACK, 0.75)
	await fade_out_tween.finished
	fade_completed.emit()