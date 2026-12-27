extends Area2D

signal pickup(type: String)
signal hurt

@export var speed = 350

var velocity = Vector2.ZERO
var screensize = Vector2(480, 720)


func _process(delta):
	# Get input for 8-directional movement
	velocity = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	
	# Move the player's position
	position += velocity * speed * delta
	position.x = clamp(position.x, 0, screensize.x)
	position.y = clamp(position.y, 0, screensize.y)

	var next_animation: StringName
	if velocity == Vector2.ZERO:
		next_animation = &"idle"
	elif absf(velocity.x) >= absf(velocity.y):
		next_animation = &"run"
		$AnimatedSprite2D.flip_h = velocity.x < 0
	elif velocity.y < 0:
		next_animation = &"run_up"
		$AnimatedSprite2D.flip_h = false
	else:
		next_animation = &"run_down"
		$AnimatedSprite2D.flip_h = false

	if $AnimatedSprite2D.animation != next_animation:
		$AnimatedSprite2D.play(next_animation)


func start():
	monitoring = true
	set_process(true)
	position = screensize / 2
	$AnimatedSprite2D.play("idle")


func die():
	set_deferred("monitoring", false)
	$AnimatedSprite2D.play("hurt")
	set_process(false)

	
func _on_area_entered(area):
	if area.is_in_group("coins"):
		area.pickup()
		pickup.emit("coin")
	if area.is_in_group("powerups"):
		area.pickup()
		pickup.emit("powerup")
	if area.is_in_group("obstacles"):
		die()
		hurt.emit()
