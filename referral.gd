extends Node2D

@export var bullet : PackedScene

func _enter_tree() -> void:
	look_at(get_global_mouse_position())
	attack()

func spawn_bullet(rotation) -> void:
	var bullet_instance = bullet.instantiate()
	add_child(bullet_instance)
	bullet_instance.transform = $FirePoint.transform
	bullet_instance.rotation = bullet_instance.rotation + rotation

func attack() -> void:
	for i in range(50):
		spawn_bullet(0)
		var timer = Timer.new()
		add_child(timer)
		timer.wait_time = 0.05  # Set the wait time to 1 second
		timer.one_shot = true   # Set to true if you want it to trigger only once
		timer.start()
		await timer.timeout

func _on_delete_timer_timeout() -> void:
	queue_free()
