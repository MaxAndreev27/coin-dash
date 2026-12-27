extends Node

@export var coin_scene: PackedScene
@export var powerup_scene: PackedScene
@export var playtime = 30

const MAX_LIVES = 3
const ITEM_COLLISION_RADIUS = 24.0
const SPAWN_ATTEMPTS = 64

var level
var score
var time_left
var lives = MAX_LIVES
var screensize
var playing = false


func _ready():
	randomize()
	screensize = get_viewport().get_visible_rect().size
	$Player.screensize = screensize
	$Player.hide()

func new_game():
	playing = true
	level = 10
	score = 0
	time_left = playtime
	lives = MAX_LIVES
	$Player.start()
	$Player.show()
	$GameTimer.start()
	$HUD.update_score(score)
	$HUD.update_timer(time_left)
	$HUD.update_lives(lives)
	spawn_coins()


func spawn_coins():
	$LevelSound.play()
	for i in level + 4:
		var spawn_position: Variant = find_safe_spawn_position(ITEM_COLLISION_RADIUS)
		if not spawn_position is Vector2:
			break

		var c = coin_scene.instantiate()
		c.screensize = screensize
		c.position = spawn_position
		add_child(c)


func find_safe_spawn_position(padding: float) -> Variant:
	for attempt in SPAWN_ATTEMPTS:
		var candidate := Vector2(
			randf_range(padding, screensize.x - padding),
			randf_range(padding, screensize.y - padding)
		)
		if _is_clear_of_obstacles(candidate, padding):
			return candidate

	push_warning("Could not find a safe spawn position outside obstacle areas.")
	return null


func _is_clear_of_obstacles(candidate: Vector2, padding: float) -> bool:
	var candidate_global := candidate
	for obstacle in get_tree().get_nodes_in_group("obstacles"):
		var collision_shape := obstacle.get_node_or_null("CollisionShape2D") as CollisionShape2D
		if collision_shape == null or collision_shape.disabled or collision_shape.shape == null:
			continue

		var local_bounds := collision_shape.shape.get_rect()
		var shape_transform := collision_shape.global_transform
		var corners := [
			shape_transform * local_bounds.position,
			shape_transform * Vector2(local_bounds.end.x, local_bounds.position.y),
			shape_transform * local_bounds.end,
			shape_transform * Vector2(local_bounds.position.x, local_bounds.end.y),
		]
		var world_bounds := Rect2(corners[0], Vector2.ZERO)
		for corner in corners.slice(1):
			world_bounds = world_bounds.expand(corner)
		if world_bounds.grow(padding).has_point(candidate_global):
			return false

	return true


func _process(delta):
	if playing and get_tree().get_nodes_in_group("coins").size() == 0:
		level += 1
		time_left += 5
		spawn_coins()
		$PowerupTimer.wait_time = randf_range(5, 10)
		$PowerupTimer.start()


func _on_game_timer_timeout():
	time_left -= 1
	$HUD.update_timer(time_left)
	if time_left <= 0:
		game_over()


func _on_player_hurt():
	if not playing:
		return

	lives -= 1
	$HUD.update_lives(lives)
	if lives <= 0:
		game_over()
	else:
		await get_tree().create_timer(0.45).timeout
		if playing:
			$Player.start()


func _on_player_pickup(type):
	match type:
		"coin":
			$CoinSound.play()
			score += 1
			$HUD.update_score(score)
		"powerup":
			$PowerupSound.play()
			time_left += 5
			$HUD.update_timer(time_left)


func game_over():
	$EndSound.play()
	playing = false
	$GameTimer.stop()
	$PowerupTimer.stop()
	get_tree().call_group("coins", "queue_free")
	$HUD.show_game_over()
	$Player.die()


func _on_hud_start_game():
	new_game()


func _on_powerup_timer_timeout():
	var spawn_position: Variant = find_safe_spawn_position(ITEM_COLLISION_RADIUS)
	if not spawn_position is Vector2:
		return

	var p = powerup_scene.instantiate()
	p.screensize = screensize
	p.position = spawn_position
	add_child(p)
