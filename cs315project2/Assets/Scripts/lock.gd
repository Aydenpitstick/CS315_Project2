extends StaticBody2D
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if get_node("/root/GameController").key == true:
		self.queue_free()
		
