## Pulled from one of my other projects (Date the Creeps) for the sake of getting it up quickly.
extends Control

var news_stories: Array[NewsStory] = [NewsStory.new("test", "hello world!\nhello test!"), NewsStory.new("test2", "hello world again!"), NewsStory.new("test3", "hello world again again!")]
var news_blocks: Array[String] = []
var current_story_index := 0

@export var dialogue_box: RichTextLabel
@export var continue_icon: TextureRect
@export var sound_effect: AudioStreamPlayer

var _dialogue := ""
var _current_dialogue := ""

var dialogue_drawing := false
signal finished_drawing

var dialogue_speed := 0.01
var dialogue_timer := 0.0
var curr_pos := 0

func set_speed(speed: float) -> void:
	dialogue_speed = speed
	dialogue_timer = 0.0

func play_audio(audio: AudioStream, is_blocking = false):
	sound_effect.stream = audio
	sound_effect.play()

	if is_blocking:
		await sound_effect.finished

### Queue drawing the dialogue if something is currently drawing, otherwise continuing
func draw_dialogue(text: String) -> void:
	if dialogue_drawing:
		await finished_drawing

	continue_icon.hide()

	_current_dialogue = ""
	_dialogue = text
	curr_pos = 0

	dialogue_drawing = true

### Update the dialogue text box with the current dialogue progress
func update_dialogue(text: String) -> void:
	dialogue_box.text = text

func _process(delta: float) -> void:
	if dialogue_drawing:
		dialogue_timer -= delta

		if dialogue_timer <= 0:
			_current_dialogue += _dialogue[curr_pos]
			curr_pos += 1

			update_dialogue(_current_dialogue)

			dialogue_timer = dialogue_speed

		# Emit finished drawing when string is exhausted
		if curr_pos == _dialogue.length():
			dialogue_drawing = false
			finished_drawing.emit()
			continue_icon.show()

	if Input.is_action_just_pressed("ui_accept") and not dialogue_drawing:
		continue_icon.hide()
		current_story_index += 1
		if current_story_index > news_blocks.size() - 1:
			if GameManager.game_over:
				get_tree().change_scene_to_file("uid://dyktu1bwqygp5") # Change scene to main_menu
			else:
				get_tree().change_scene_to_file("uid://etll6jq6as05")
		else:
			draw_dialogue(news_blocks[current_story_index])

func _ready() -> void:
	news_stories = GameManager.get_queued_news_stories()

	for story in news_stories:
		for s in story.news_content.split("\n", false):
			news_blocks.append(s)

	draw_dialogue(news_blocks[current_story_index])

	# Setup continue icon movement
	var initial_position := continue_icon.position
	var tween := continue_icon.create_tween().set_loops()
	tween.tween_property(continue_icon, "offset_transform_position", Vector2(initial_position.x, initial_position.y+5), 1).set_trans(Tween.TRANS_SINE)
	tween.tween_property(continue_icon, "offset_transform_position", Vector2(initial_position.x, initial_position.y), 1).set_trans(Tween.TRANS_SINE)
	continue_icon.hide()
