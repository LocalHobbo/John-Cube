extends CharacterBody3D

var dash_speed := 90.0
var dash_target : Vector3
var is_dashing := false

@onready var camera: Camera3D = $"../Camera3D"


func _input(event):
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
		var mouse_pos = event.position
		var from = camera.project_ray_origin(mouse_pos)
		var to = from + camera.project_ray_normal(mouse_pos) * 1000
		
		# Create ray query
		var ray = PhysicsRayQueryParameters3D.new()
		ray.from = from
		ray.to = to
		
		# Perform raycast
		var space_state = get_world_3d().direct_space_state
		var result = space_state.intersect_ray(ray)
		
		if result:
			dash_target = result.position
			is_dashing = true

func _physics_process(delta):
	if is_dashing:
		var direction = dash_target - global_position
		direction.y = 0  # Ignore vertical difference
		direction = direction.normalized()
		
		velocity = direction * dash_speed
		
		# Stop when close enough (on XZ plane)
		if (global_position - dash_target).length() < 0.5:
			velocity = Vector3.ZERO
			is_dashing = false
	
	move_and_slide()
