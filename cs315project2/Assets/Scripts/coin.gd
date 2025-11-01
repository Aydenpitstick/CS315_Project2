extends Area2D

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		get_node("/root/GameController").gainCoin()
		$Coin.play()
		self.visible = false
		await $Coin.finished
		self.queue_free()
