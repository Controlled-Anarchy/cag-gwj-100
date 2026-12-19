class_name NewsStory
extends Resource

@export var news_title: String
@export_multiline var news_content: String

func _init(title: String, content: String) -> void:
    news_title = title
    news_content = content