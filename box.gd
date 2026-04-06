extends CharacterBody2D

const TILESIZE = 32
@onready var ray: RayCast2D = $RayCast2D

var inputs = {
	"move_up" : Vector2.UP,
	"move_left" : Vector2.LEFT,
	"move_down" : Vector2.DOWN,
	"move_right" : Vector2.RIGHT,
}
			
			
func can_move(dir):
	var vector_pos = inputs[dir]*TILESIZE
	
	# check if the ray is not colliding, then we can move
	ray.target_position = vector_pos
	ray.force_raycast_update()
	if not ray.is_colliding():
		position += vector_pos
		return true
	return false
