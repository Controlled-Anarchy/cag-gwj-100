class_name ProjectFolderInteractible
extends Control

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
	project_number_label.text = "Proposal %s" % project_number
	project_name_label.text = proj_data.project_short_name


#TODO: add instancing logic for opening folder views
func _on_pressed() -> void:
	print("dispatching element")
