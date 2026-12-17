extends Control

const FOLDER_TEXTURE_BOTH_PAGES: CompressedTexture2D = preload("uid://dc407p06twd0v")
const FOLDER_TEXTURE_LEFT_PAGE_ONLY: CompressedTexture2D = preload("uid://b2223mrit2q3e")
const FOLDER_TEXTURE_RIGHT_PAGE_ONLY: CompressedTexture2D = preload("uid://bx876fgdc3488")
const PROJECT_TAB_SCENE: PackedScene = preload("uid://c43uk1epfaf71")

@export var folder_texture: TextureRect
@export var tabs_container: VBoxContainer