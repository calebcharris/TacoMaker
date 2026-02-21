extends Node2D

@export var ingredient_scene: PackedScene

var selected_key: String = "beef"
var holding := false

var ingredient_defs := {
	"beef": {"paths": ["res://sprites/beef1.png", "res://sprites/beef2.png", "res://sprites/beef3.png"], "radius": 3.0 },
	"cheese": { "paths": ["res://sprites/cheese1.png","res://sprites/cheese2.png","res://sprites/cheese3.png"], "radius": 4.5 },
	"lettuce":{ "paths": ["res://sprites/lettuce1.png","res://sprites/lettuce2.png","res://sprites/lettuce3.png"], "radius": 4.5 },
	#"fire":   { "paths": ["res://sprites/fire_sauce.png"], "radius": 4.0 },
}

func _ready() -> void:
	randomize()
	
func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		holding = event.pressed
		
func _physics_process(_dt: float) -> void:
	if holding:
		_drop_piece_at(get_global_mouse_position())
		
func _drop_piece_at(pos: Vector2) -> void:
	var def = ingredient_defs[selected_key]
	var paths: Array = def["paths"]
	var tex: Texture2D = load(paths[randi() % paths.size()])
	var radius: float = def["radius"]
	
	var piece = ingredient_scene.instantiate()
	get_tree().current_scene.add_child(piece)
	piece.global_position = pos
	
	# slight random toss so piles look natural
	piece.linear_velocity = Vector2(randf_range(-20, 20), randf_range(-10, 10))
	piece.angular_velocity = randf_range(-8, 8)
	
	piece.configure(tex, radius)
	
