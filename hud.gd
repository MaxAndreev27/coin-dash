extends CanvasLayer

signal start_game


func update_score(value):
	$MarginContainer/Score.text = str(value)


func update_timer(value):
	$MarginContainer/Time.text = str(value)


func update_lives(value: int):
	for index in $Lives.get_child_count():
		var heart: TextureRect = $Lives.get_child(index)
		heart.modulate = Color.WHITE if index < value else Color(0.35, 0.35, 0.35, 0.65)


func show_message(text):
	$Message.text = text
	$Message.show()
	$Timer.start()


func _on_timer_timeout():
	$Message.hide()


func _on_start_button_pressed():
	$StartButton.hide()
	$Message.hide()
	start_game.emit()


func show_game_over():
	show_message("Game Over")
	await $Timer.timeout
	$StartButton.show()
	$Message.text = "Coin Dash!"
	$Message.show()
