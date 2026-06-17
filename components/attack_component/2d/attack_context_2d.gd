## AttackContext is a refcounted object that contains the needed information to convert an 
## attack definition into an attack instance
class_name AttackContext2D
extends RefCounted

## The node performing the attack.
var attacker: Node2D

## The parent node that attack instances should be added to.
var attack_parent: Node

## The world-space position where the attack should originate.
var origin_position: Vector2 = Vector2.ZERO

## The normalized attack direction.
var direction: Vector2 = Vector2.RIGHT

## The damage this attack should apply.
var damage: float = 1.0

## The speed this attack should use if relevant.
var speed: float = 0.0

## The amount of time this attack should remain active if relevant.
var lifetime: float = 0.0

## Creates an attack context.
func _init(
	attacker_value: Node2D,
	attack_parent_value: Node,
	origin_position_value: Vector2,
	direction_value: Vector2,
	damage_value: float = 1.0,
	speed_value: float = 0.0,
	lifetime_value: float = 0.0
) -> void:
	attacker = attacker_value
	attack_parent = attack_parent_value
	origin_position = origin_position_value
	direction = direction_value.normalized()
	damage = damage_value
	speed = speed_value
	lifetime = lifetime_value
