extends Area2D

var screensize = Vector2.ZERO


func _ready():
	$Timer.start(randf_range(3, 8))
	$AnimatedSprite2d.frame = 0


func pickup():
	$CollisionShape2d.set_deferred("disabled", true)
	var tw = create_tween().set_parallel().set_trans(Tween.TRANS_QUAD)
	tw.tween_property(self, "scale", scale * 3, 0.3)
	tw.tween_property(self, "modulate:a", 0.0, 0.3)
	await tw.finished
	queue_free()
	
	

func _on_timer_timeout():
	$AnimatedSprite2d.frame = 0
	$AnimatedSprite2d.play()


func _on_lifetime_timeout():
	queue_free()


func _on_area_entered(area):
	if area.is_in_group("obstacles"):
		var game := get_parent()
		if game.has_method("find_safe_spawn_position"):
			var spawn_position: Variant = game.call("find_safe_spawn_position", 24.0)
			if spawn_position is Vector2:
				position = spawn_position
