extends TextureRect

enum Type {
	PROPOSED,
	EXISTING,
}

const PASSIVE_SHADER_THICKNESS: float = 0.0
const HOVERED_SHADER_THICKNESS: float = 2.0

@export var type: Type


func _ready() -> void:
	mouse_entered.connect(_on_mouse_entered)
	mouse_exited.connect(_on_mouse_exited)


func _gui_input(event: InputEvent) -> void:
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


func _on_mouse_entered() -> void:
	material.set_shader_parameter("thickness", HOVERED_SHADER_THICKNESS)


func _on_mouse_exited() -> void:
	material.set_shader_parameter("thickness", PASSIVE_SHADER_THICKNESS)
