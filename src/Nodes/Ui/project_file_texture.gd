extends TextureRect

const PASSIVE_SHADER_THICKNESS: float = 0.0
const HOVERED_SHADER_THICKNESS: float = 2.0

func _ready() -> void:
	mouse_entered.connect(_on_mouse_entered)
	mouse_exited.connect(_on_mouse_exited)


func _on_mouse_entered() -> void:
	material.set_shader_parameter("thickness", HOVERED_SHADER_THICKNESS)


func _on_mouse_exited() -> void:
	material.set_shader_parameter("thickness", PASSIVE_SHADER_THICKNESS)