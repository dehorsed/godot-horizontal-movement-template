@export var move_speed := 5.0
@export var move_time_to_reach_speed := 0.3
# Deceleration is a bit greater than acceleration
@export var move_time_to_stop := 0.2
@export var air_control := 0.3 

var acceleration: float = move_speed / move_time_to_reach_speed
var deceleration: float = move_speed / move_time_to_stop

var target_direction: Vector2

func move(delta: float) -> void:
	var current_deceleration := deceleration * delta
	
	if target_direction.length_squared() > 0:
		var target_velocity := target_direction.normalized() * move_speed
		var current_velocity := Vector2(velocity.x, velocity.z)

		# Accelerate or decelerate
		var step: float
		if current_velocity.dot(target_velocity) < 0:
			step = current_deceleration
		else:
			step = acceleration * delta
			
		if not is_on_floor():
			step *= air_control

		# Step to target velocity
		velocity.x = move_toward(velocity.x, target_velocity.x, step)
		velocity.z = move_toward(velocity.z, target_velocity.y, step)
	else:
		# Stop
		velocity.x = move_toward(velocity.x, 0.0, current_deceleration)
		velocity.z = move_toward(velocity.z, 0.0, current_deceleration)
