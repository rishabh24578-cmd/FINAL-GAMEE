extends Area2D

const TILE := 38.4

@export var tiles_wide := 4.5   # total width of the ∞
@export var speed := 1.5

@onready var anim = $AnimatedSprite2D

var width := tiles_wide * TILE / 2.0   # half the width
var height := width * 0.3              # keeps the same shape
var center := Vector2.ZERO
var time := 0.0

func _ready():
	width = tiles_wide * TILE / 2.0
	height = width * 0.3
	center = position
	anim.play("fly")

func _process(delta):
	time += delta * speed
	position.x = center.x + sin(time) * width
	position.y = center.y + sin(time * 2) * height

	# face the way it is moving (the art faces left)
	anim.flip_h = cos(time) > 0
