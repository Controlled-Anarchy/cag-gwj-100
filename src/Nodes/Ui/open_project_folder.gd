extends Control

@export var project_sheet: Control
@export var close_button: TextureButton


func _ready() -> void:
	close_button.pressed.connect(_close_element)


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("close_ui"):
		_close_element()


func setup(project: Project) -> void:
	project_sheet.setup(project)


func _close_element() -> void:
	GlobalEvents.ui_element_removed.emit()


# const FOLDER_TEXTURE_BOTH_PAGES: CompressedTexture2D = preload("uid://dc407p06twd0v")
# const FOLDER_TEXTURE_LEFT_PAGE_ONLY: CompressedTexture2D = preload("uid://b2223mrit2q3e")
# const FOLDER_TEXTURE_RIGHT_PAGE_ONLY: CompressedTexture2D = preload("uid://bx876fgdc3488")
# 
# @export var folder_texture: TextureRect
# @export var page_right_zone: Control
# @export var page_left_zone: Control
# @export var number_of_pages: int = 2
# 
# var _current_page_index: int = 0
# 
# 
# func _ready() -> void:
# 	folder_texture.texture = FOLDER_TEXTURE_RIGHT_PAGE_ONLY
# 	page_left_zone.mouse_entered.connect(_on_mouse_entered.bind(0))
# 	page_left_zone.mouse_exited.connect(_on_mouse_exited)
# 	page_left_zone.gui_input.connect(_on_gui_input.bind(0))
# 	page_right_zone.mouse_entered.connect(_on_mouse_entered.bind(1))
# 	page_right_zone.mouse_exited.connect(_on_mouse_exited)
# 	page_right_zone.gui_input.connect(_on_gui_input.bind(1))
# 
# 
# func _turn_page_right() -> void:
# 	if _current_page_index >= number_of_pages:
# 		return
# 	print("turning page right")
# 	_current_page_index += 1
# 	if _current_page_index < number_of_pages:
# 		folder_texture.texture = FOLDER_TEXTURE_BOTH_PAGES
# 	else:
# 		folder_texture.texture = FOLDER_TEXTURE_LEFT_PAGE_ONLY
# 		Input.set_custom_mouse_cursor(Cursors.ARROW)
# 
# 
# func _turn_page_left() -> void:
# 	if _current_page_index <= 0:
# 		return
# 	print("turning page left")
# 	_current_page_index -= 1
# 	if _current_page_index > 0:
# 		folder_texture.texture = FOLDER_TEXTURE_BOTH_PAGES
# 	else:
# 		folder_texture.texture = FOLDER_TEXTURE_RIGHT_PAGE_ONLY
# 		Input.set_custom_mouse_cursor(Cursors.ARROW)
# 
# 
# 
# func _on_mouse_entered(zone_id: int) -> void:
# 	match zone_id:
# 		0: 
# 			if _current_page_index > 0:
# 				Input.set_custom_mouse_cursor(Cursors.POINT_LEFT)
# 			else:
# 				Input.set_custom_mouse_cursor(Cursors.ARROW)
# 		1:
# 			if _current_page_index < number_of_pages:
# 				Input.set_custom_mouse_cursor(Cursors.POINT_RIGHT)
# 			else:
# 				Input.set_custom_mouse_cursor(Cursors.ARROW)
# 
# 
# func _on_mouse_exited() -> void:
# 	Input.set_custom_mouse_cursor(Cursors.ARROW)
# 
# 
# func _on_gui_input(event: InputEvent, zone_id: int) -> void:
# 	if not event is InputEventMouseButton:
# 		return
# 	if not event.pressed:
# 		return
# 	match zone_id:
# 		0: _turn_page_left()
# 		1: _turn_page_right()
