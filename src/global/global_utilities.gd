extends Node

const POINTER: AtlasTexture = preload("uid://doi21fmf178ay")
const SELECT: AtlasTexture = preload("uid://1ipjw1es45q4")
const POINT_LEFT: AtlasTexture = preload("uid://deqgcdwc5x3ev")
const POINT_RIGHT: AtlasTexture = preload("uid://dkq2g3p645k7n")


func _ready() -> void:
	Input.set_custom_mouse_cursor(POINTER, )