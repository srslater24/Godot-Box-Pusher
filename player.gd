extends CharacterBody2D

const TILESIZE = 32
@onready var ray: RayCast2D = $RayCast2D

var inputs = {
	"move_up" : Vector2.UP,
	"move_left" : Vector2.LEFT,
	"move_down" : Vector2.DOWN,
	"move_right" : Vector2.RIGHT,
}



func _unhandled_input(event: InputEvent) -> void:
	for dir in inputs.keys():
		if event.is_action_pressed(dir):
			move(dir)
			
			
func move(dir):
	var vector_pos = inputs[dir]*TILESIZE
	
	# check if the ray is not colliding, then we can move
	ray.target_position = vector_pos
	ray.force_raycast_update()
	if not ray.is_colliding():
		position += vector_pos
	else:
		var collider = ray.get_collider()
		if collider.is_in_group("box"):
			if collider.can_move(dir):
				position += vector_pos
	animation()
	
func animation():
	var tween = create_tween()
	tween.tween_property(self, "scale", Vector2(0.8,1.2), 0.05)
	tween.tween_property(self, "scale", Vector2(1.2,0.8), 0.05)
	tween.tween_property(self, "scale", Vector2(1,1), 0.05)
