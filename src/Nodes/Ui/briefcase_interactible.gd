extends Control

const PASSIVE_SHADER_THICKNESS: float = 0.0
const HOVERED_SHADER_THICKNESS: float = 2.0

@export var briefcase_texture: TextureRect


func _ready() -> void:
	briefcase_texture.mouse_entered.connect(_on_mouse_entered)
	briefcase_texture.mouse_exited.connect(_on_mouse_exited)


func _on_mouse_entered() -> void:
	briefcase_texture.material.set_shader_parameter("thickness", HOVERED_SHADER_THICKNESS)


func _on_mouse_exited() -> void:
	briefcase_texture.material.set_shader_parameter("thickness", PASSIVE_SHADER_THICKNESS)