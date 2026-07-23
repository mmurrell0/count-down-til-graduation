extends Area2D

var speed = 500.0
var damage = 50

func _physics_process(delta):
	position += transform.x * speed * delta
