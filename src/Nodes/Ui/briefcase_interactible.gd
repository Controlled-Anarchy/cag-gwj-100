extends Control

const ACTIVE_PROJECTS_FOLDER_SCENE: PackedScene = preload("uid://cmjhonlob31jv")

@export var button: TextureButton 


func _ready() -> void:
	GameManager.projects_updated.connect(_on_projects_updated)
	GameManager.new_cycle_started.connect(_on_new_cycle_started)
	var texture: Texture2D = button.texture_normal
	var image: Image = texture.get_image()
	var bitmap: BitMap = BitMap.new()
	bitmap.create_from_image_alpha(image, 0.9)
	button.texture_click_mask = bitmap
	button.pressed.connect(_on_pressed)


func _on_projects_updated() -> void:
	print("received")
	if not GameManager.accepted_projects.is_empty():
		show()


func _on_pressed() -> void:
	if len(GameManager.accepted_projects) > 0:
		print("opening")
		var active_projects_folder: Control = ACTIVE_PROJECTS_FOLDER_SCENE.instantiate()
		GlobalEvents.ui_element_dispatched.emit(active_projects_folder)


func _on_new_cycle_started() -> void:
	if not GameManager.accepted_projects.is_empty():
		show()