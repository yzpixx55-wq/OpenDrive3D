extends CharacterBody3D

var speed: float = 0.0

@export var max_speed: float = 42.0
@export var acceleration: float = 18.0
@export var brake_power: float = 32.0
@export var friction: float = 8.0
@export var steering_speed: float = 1.8

var gravity: float = 20.0

func _physics_process(delta: float) -> void:
    var gas := Input.get_action_strength("accelerate")
    var brake := Input.get_action_strength("brake")

    if gas > 0.0:
        speed = move_toward(
            speed,
            max_speed,
            acceleration * delta
        )
    elif brake > 0.0:
        speed = move_toward(
            speed,
            0.0,
            brake_power * delta
        )
    else:
        speed = move_toward(
            speed,
            0.0,
            friction * delta
        )

    var steering := Input.get_axis(
        "steer_left",
        "steer_right"
    )

    var steering_factor := clamp(
        abs(speed) / 5.0,
        0.0,
        1.0
    )

    rotation.y -= steering * steering_speed * steering_factor * delta

    var forward := -global_transform.basis.z

    velocity.x = forward.x * speed
    velocity.z = forward.z * speed

    if not is_on_floor():
        velocity.y -= gravity * delta
    else:
        velocity.y = -0.5

    move_and_slide()
