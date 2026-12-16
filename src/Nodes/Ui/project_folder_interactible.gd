extends Control

enum FolderType {
	PROPOSED,
	ACTIVE,
}

const PASSIVE_SHADER_THICKNESS: float = 0.0
const HOVERED_SHADER_THICKNESS: float = 4.0

@export var folder_type: FolderType
@export var project_number: Label
@export var project_text: Label
@export var folder_texture: TextureRect


func _ready() -> void:
	folder_texture.mouse_entered.connect(_on_mouse_entered)
	folder_texture.mouse_exited.connect(_on_mouse_exited)
	folder_texture.gui_input.connect(_on_gui_input)
	if folder_type == FolderType.ACTIVE:
		folder_texture.rotation_degrees = randf_range(-30.0, 30.0)


func _on_mouse_entered() -> void:
	folder_texture.material.set_shader_parameter("thickness", HOVERED_SHADER_THICKNESS)


func _on_mouse_exited() -> void:
	folder_texture.material.set_shader_parameter("thickness", PASSIVE_SHADER_THICKNESS)


func _on_gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		match event.button_index:
			MOUSE_BUTTON_LEFT: _left_click()
			MOUSE_BUTTON_RIGHT: _right_click()


#TODO: add instancing logic for opening folder views
func _left_click() -> void:
	# match type:
	# Type.PROPOSED:
	# connects to opening a proposal folder on screen
	# Type.EXISTING:
	# connects to opening an existing project folder
	return


func _right_click() -> void:
	return