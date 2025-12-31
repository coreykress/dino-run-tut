extends CharacterBody2D

const JUMP_SPEED = -1800.0
const GRAVITY : int = 4200
var is_idle = true


func _physics_process(delta: float) -> void:
	if is_idle:
		$AnimatedSprite2D.play("idle")
		return
	velocity.y += GRAVITY * delta
	if is_on_floor():
		$RunCol.disabled = false
		if Input.is_action_pressed("ui_accept"):
			velocity.y = JUMP_SPEED
			#$JumpSound.play()
		elif Input.is_action_pressed("ui_down"):
			$AnimatedSprite2D.play("duck")
			$RunCol.disabled = true
		else:
			$AnimatedSprite2D.play("run")
	else:
		$AnimatedSprite2D.play("jump")
		
	move_and_slide()

func set_idle(flag: bool) -> void:
	is_idle = flag
