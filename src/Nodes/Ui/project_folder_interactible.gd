class_name ProjectFolderInteractible
extends Control

const PROJECT_FOLDER_SCENE: PackedScene = preload("uid://bydlqrpuuwey3")

var project_data: Project

@export var button: TextureButton
@export var project_number_label: Label
@export var project_name_label: Label
@export var folder_texture: TextureRect


func _ready() -> void:
	var texture: Texture2D = button.texture_normal
	var image: Image = texture.get_image()
	var bitmap: BitMap = BitMap.new()
	bitmap.create_from_image_alpha(image, 0.9)
	button.texture_click_mask = bitmap
	button.pressed.connect(_on_pressed)


func setup(project_number: int, proj_data: Project) -> void:
	self.project_data = proj_data
	print(proj_data)
	project_number_label.text = "Proposal %s" % project_number
	project_name_label.text = proj_data.project_short_name


func _on_pressed() -> void:
	var open_folder: Control = PROJECT_FOLDER_SCENE.instantiate()
	open_folder.setup(project_data)
	GlobalEvents.ui_element_dispatched.emit(open_folder)
