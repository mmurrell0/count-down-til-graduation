extends CharacterBody2D

const SPEED = 300.0

@export var bullet : PackedScene
@export var referral : PackedScene

@export var attackBasic : bool = true
@export var attackRapid : bool = false
@export var attackTriple : bool = false

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("attack"):
		if attackBasic:
			basic_attack()
		elif attackRapid:
			rapid_shot()
		elif attackTriple:
			triple_shot()
	elif event.is_action_pressed("super_attack"):
		referral_shot()

func _physics_process(delta: float) -> void:
	movement()
	look_at(get_global_mouse_position())
	
	move_and_slide()

func movement() -> void:
	var direction = Input.get_vector("left", "right", "up", "down").limit_length()
	velocity = direction * SPEED

func spawn_bullet(rotation) -> void:
	var bullet_instance = bullet.instantiate()
	owner.add_child(bullet_instance)
	bullet_instance.transform = $FirePoint.global_transform
	bullet_instance.rotation = bullet_instance.rotation + rotation

func basic_attack() -> void:
	var rotation = 0
	spawn_bullet(rotation)

func rapid_shot() -> void:
	var rotation = 0
	for i in range(3):
		spawn_bullet(rotation)
		var timer = Timer.new()
		add_child(timer)
		timer.wait_time = 0.1  # Set the wait time to 1 second
		timer.one_shot = true   # Set to true if you want it to trigger only once
		timer.start()
		await timer.timeout

func triple_shot() -> void:
	var rotation = 0.5
	spawn_bullet(0)
	spawn_bullet(rotation)
	spawn_bullet(-rotation)

func referral_shot():
	var referral_instance = referral.instantiate()
	owner.add_child(referral_instance)
	referral_instance.transform = $ReferralFirePoint.global_transform
