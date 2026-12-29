extends CanvasLayer

var coins := 0
var label := Label.new()

func _ready():
	add_to_group("hud")
	label.position = Vector2(16, 12)
	label.add_theme_font_size_override("font_size", 28)
	add_child(label)
	update_label()

func add_coin():
	coins += 1
	update_label()

func update_label():
	label.text = "Coins: %d" % coins
