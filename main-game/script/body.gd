extends AnimatableBody2D

@export var dip := 20.0      # lower this to about 6 once it works
@export var debug := true    # turn off once it works

@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var shape: CollisionShape2D = $CollisionShape2D
@onready var area: Area2D = $Area2D
@onready var sprite_y := sprite.position.y
@onready var shape_y := shape.position.y

var bent := false
var tween: Tween
var last_report := ""

func _ready():
	sprite.play("rest")
	if debug:
		print("Lily pad script is running")

func _physics_process(_delta):
	var standing := false
	var report := "nothing in area"

	for b in area.get_overlapping_bodies():
		if b == self:
			continue
		if b is CharacterBody2D:
			report = "%s in area, on floor: %s" % [b.name, b.is_on_floor()]
			if b.is_on_floor():
				standing = true
		else:
			report = "%s in area, but it is not a CharacterBody2D" % b.name

	if debug and report != last_report:
		print(report)
		last_report = report

	if standing != bent:
		set_bent(standing)

func set_bent(value: bool):
	bent = value
	sprite.play("bent" if bent else "rest")
	if debug:
		print("bent = ", bent)

	var offset := dip if bent else 0.0

	if tween:
		tween.kill()
	tween = create_tween().set_parallel()
	tween.set_process_mode(Tween.TWEEN_PROCESS_PHYSICS)
	tween.set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	tween.tween_property(sprite, "position:y", sprite_y + offset, 0.2)
	tween.tween_property(shape, "position:y", shape_y + offset, 0.2)
