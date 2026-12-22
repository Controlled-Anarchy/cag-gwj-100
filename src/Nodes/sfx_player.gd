extends AudioStreamPlayer


func _ready() -> void:
	GlobalEvents.sfx_dispatched.connect(_on_sfx_dispatched)


func _on_sfx_dispatched() -> void:
	play()