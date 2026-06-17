## Abstract attack definition resource, actually defines the attack
@abstract class_name AttackDefinition2D
extends Resource

## The amount of time in seconds between attacks.
@export var cooldown: float = 0.2

## The distance from the attacker center where the attack starts.
@export var spawn_distance: float = 12.0

## Performs the attack.
@abstract func perform_attack(context: AttackContext2D) -> void
