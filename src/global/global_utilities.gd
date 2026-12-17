extends Node

const ARROW: AtlasTexture = preload("uid://doi21fmf178ay")
const POINTING_HAND: AtlasTexture = preload("uid://1ipjw1es45q4")
const FORBIDDEN: AtlasTexture = preload("uid://dhwhwt5by53oc")
const POINT_LEFT: AtlasTexture = preload("uid://deqgcdwc5x3ev")
const POINT_RIGHT: AtlasTexture = preload("uid://dkq2g3p645k7n")


func _ready() -> void:
	Input.set_custom_mouse_cursor(ARROW, Input.CURSOR_ARROW)