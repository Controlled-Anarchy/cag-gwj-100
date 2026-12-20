extends Control

const PLUS_SPRITE: CompressedTexture2D = preload("uid://caqj0ko02lq1i")
const MINUS_SPRITE: CompressedTexture2D = preload("uid://bemmx7wjvux5y")

@export var project_name_label: Label
@export var initial_cost_label: Label
@export var ongoing_cost_label: Label

@export var money_effects_container: HBoxContainer
@export var defense_effects_container: HBoxContainer
@export var logi_effects_container: HBoxContainer
@export var popularity_effects_container: HBoxContainer

@export var description_label: RichTextLabel

@export var accept_button: Button

func setup(p_project: Project) -> void:
	project_name_label.text = p_project.project_name
	initial_cost_label.text = "$%s" % str(-p_project.initial_money)
	ongoing_cost_label.text = "$%s" % str(-p_project.rec_money)
	description_label.text = p_project.project_description
	set_effect_values(0, p_project.projected_money)
	set_effect_values(1, p_project.projected_defense)
	set_effect_values(2, p_project.projected_logistics)
	set_effect_values(3, p_project.projected_popularity)
	accept_button.pressed.connect(
			func() -> void:
				GameManager.accept_project(p_project)
				GlobalEvents.ui_element_removed.emit()
	)
	if GameManager.is_project_accepted(p_project):
		accept_button.hide()


func set_effect_values(type: int, value: int) -> void:
	var effects: Array[Node]
	match type:
		0: effects = money_effects_container.get_children()
		1: effects = defense_effects_container.get_children()
		2: effects = logi_effects_container.get_children()
		3: effects = popularity_effects_container.get_children()
	match value:
		0:
			for t: TextureRect in effects:
				t.hide()
		1: 
			effects[0].texture = MINUS_SPRITE
			effects[0].show()
		2:
			effects[0].texture = MINUS_SPRITE
			effects[1].texture = MINUS_SPRITE
			effects[0].show()
			effects[1].show()
		3:
			effects[0].texture = PLUS_SPRITE
			effects[0].show()
		4:
			effects[0].texture = PLUS_SPRITE
			effects[1].texture = PLUS_SPRITE
			effects[0].show()
			effects[1].show()
		5: 
			for t: TextureRect in effects: 
				t.texture = PLUS_SPRITE
				t.show()
