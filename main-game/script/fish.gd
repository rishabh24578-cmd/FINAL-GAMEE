extends Area2D

const TILE := 38.4

@export var distance_tiles := 4.0   # how far it swims
@export var speed := 80.0           # pixels per second

@onready var anim: AnimatedSprite2D = $AnimatedSprite2D

var start_x := 0.0
var direction := 1.0
var caught := false

func _ready():
	start_x = position.x
	anim.play("swim")
	body_entered.connect(_on_body_entered)

func _physics_process(delta):
	position.x += direction * speed * delta

	if position.x >= start_x + distance_tiles * TILE:
		direction = -1.0
	elif position.x <= start_x:
		direction = 1.0

	anim.flip_h = direction > 0   # the art faces left

func _on_body_entered(body):
	if caught or not body is CharacterBody2D:
		return
	caught = true
	get_tree().reload_current_scene.call_deferred()
