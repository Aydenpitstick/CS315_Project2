extends Area2D

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		get_node("/root/GameController").collectKey()
		$Key.play()
		self.visible = false
		await $Key.finished
		self.queue_free()
