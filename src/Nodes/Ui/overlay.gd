extends CanvasLayer

var active_element: Control

func _ready() -> void:
	GlobalEvents.ui_element_dispatched.connect(_on_element_dispatched)
	GlobalEvents.ui_element_removed.connect(_on_element_removed)


func _on_element_dispatched(element: Control) -> void:
	if active_element:
		await active_element.tree_exited
	active_element = element
	add_child(element)


func _on_element_removed() -> void:
	active_element.queue_free()
