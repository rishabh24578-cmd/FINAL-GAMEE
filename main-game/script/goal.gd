extends Area2D

@onready var anim: AnimatedSprite2D = $AnimatedSprite2D

var finished := false

func _ready():
	print("goal script running")
	anim.stop()
	anim.animation = "open"
	anim.frame = 0   # closed
	body_entered.connect(_on_body_entered)

func _on_body_entered(body):
	print("goal touched by: ", body.name)
	if finished or not body is CharacterBody2D:
		return
	finished = true

	anim.sprite_frames.set_animation_loop("open", false)
	anim.play("open")
	await anim.animation_finished
	await get_tree().create_timer(0.5).timeout
	print("showing end screen")
	show_end_screen()

func show_end_screen():
	var layer := CanvasLayer.new()
	layer.layer = 10
	layer.process_mode = Node.PROCESS_MODE_ALWAYS
	add_child(layer)

	var bg := ColorRect.new()
	bg.color = Color(0, 0, 0, 0.75)
	layer.add_child(bg)
	bg.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)

	var box := VBoxContainer.new()
	box.alignment = BoxContainer.ALIGNMENT_CENTER
	layer.add_child(box)
	box.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)

	var label := Label.new()
	label.text = "Game Completed!"
	label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	label.add_theme_font_size_override("font_size", 48)
	box.add_child(label)

	var button := Button.new()
	button.text = "Play Again"
	button.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	button.pressed.connect(restart)
	box.add_child(button)

	get_tree().paused = true

func restart():
	get_tree().paused = false
	get_tree().reload_current_scene()
