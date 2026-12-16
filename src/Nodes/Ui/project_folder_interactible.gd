extends Control

const PASSIVE_SHADER_THICKNESS: float = 0.0
const HOVERED_SHADER_THICKNESS: float = 4.0

@export var project_number_label: Label
@export var project_name_label: Label
@export var folder_texture: TextureRect


func _ready() -> void:
	folder_texture.mouse_entered.connect(_on_mouse_entered)
	folder_texture.mouse_exited.connect(_on_mouse_exited)
	folder_texture.gui_input.connect(_on_gui_input)


func setup(project_number: int, project_name: String) -> void:
	project_number_label.text = "Proposal %s" % project_number
	project_name_label.text = project_name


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
	return


func _right_click() -> void:
	return