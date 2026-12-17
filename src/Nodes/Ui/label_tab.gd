extends Control

@export var title_label: Label

func set_title(title: String) -> void:
	title_label.text = title