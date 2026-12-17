extends Control

const FOLDER_TEXTURE_BOTH_PAGES: CompressedTexture2D = preload("uid://dc407p06twd0v")
const FOLDER_TEXTURE_LEFT_PAGE_ONLY: CompressedTexture2D = preload("uid://b2223mrit2q3e")
const FOLDER_TEXTURE_RIGHT_PAGE_ONLY: CompressedTexture2D = preload("uid://bx876fgdc3488")

@export var folder_texture: TextureRect
@export var page_right_zone: Control
@export var page_left_zone: Control


func _ready() -> void:
	folder_texture.texture = FOLDER_TEXTURE_RIGHT_PAGE_ONLY
	page_left_zone.mouse_entered.connect(_on_mouse_entered.bind(0))
	page_left_zone.mouse_exited.connect(_on_mouse_exited.bind(0))
	page_left_zone.gui_input.connect(_on_gui_input.bind(0))
	page_right_zone.mouse_entered.connect(_on_mouse_entered.bind(1))
	page_right_zone.mouse_exited.connect(_on_mouse_exited.bind(1))
	page_right_zone.gui_input.connect(_on_gui_input.bind(1))


func _on_mouse_entered(zone_id: int) -> void:
	return


func _on_mouse_exited(zone_id: int) -> void:
	return


func _on_gui_input(event: InputEvent, zone_id: int) -> void:
	return
