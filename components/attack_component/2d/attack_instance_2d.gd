## Concrete attack instance class, it is suggested that concrete attacks extend this class
class_name AttackInstance2D
extends Node2D

## The actor that created this attack.
var source: Node2D

## The direction this attack was created in.
var direction: Vector2 = Vector2.ZERO

## The damage this attack should apply.
var damage: float = 1.0

## Configures this attack instance after it is spawned.
func configure(context: AttackContext2D) -> void:
	source = context.attacker
	direction = context.direction.normalized()
	damage = context.damage
	global_position = context.origin_position
	rotation = direction.angle()
