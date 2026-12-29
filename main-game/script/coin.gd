extends Area2D

var collected := false

func _ready():
	$AnimatedSprite2D.play("spin")
	body_entered.connect(_on_body_entered)

func _on_body_entered(body):
	if collected or not body is CharacterBody2D:
		return
	collected = true
	get_tree().call_group("hud", "add_coin")
	queue_free()
