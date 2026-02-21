extends RigidBody2D

@onready var sprite: Sprite2D = $Sprite
@onready var col: CollisionShape2D = $CollisionShape2D

func configure(tex: Texture2D, radius: float) -> void:
	sprite.texture = tex
	var shape := CircleShape2D.new()
	shape.radius = radius
	col.shape = shape
