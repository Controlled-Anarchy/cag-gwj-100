extends Control

@export var button: TextureButton 


func _ready() -> void:
	var texture: Texture2D = button.texture_normal
	var image: Image = texture.get_image()
	var bitmap: BitMap = BitMap.new()
	bitmap.create_from_image_alpha(image, 0.9)
	button.texture_click_mask = bitmap

#TODO: Add logic for instancing projects scene
func _on_pressed() -> void:
	return