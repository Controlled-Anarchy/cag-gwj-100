extends AudioStreamPlayer

const BGM: AudioStreamOggVorbis = preload("uid://dowj7paoyqyex")


func _ready() -> void:
	GlobalEvents.bgm_started.connect(_on_bgm_started)


func _on_bgm_started() -> void:
	play(0.0)