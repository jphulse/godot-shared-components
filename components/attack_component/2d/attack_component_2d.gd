class_name AttackComponent2D
extends Node

## The attack definition currently used by this controller.
@export var attack_definition: AttackDefinition2D

## The actor that owns this attack controller.
@export var attacker: Node2D

## The node that spawned attacks should be added to.
@export var attack_parent: Node

## Whether attack input should be locked to cardinal directions.
@export var use_cardinal_aim: bool = true

## The timer used to control attack cooldown.
@export var attack_cooldown_timer: Timer

## Whether this controller can currently attack.
var can_attack: bool = true

## The most recent attack input.
var _attack_input: Vector2 = Vector2.ZERO

## Called when the node enters the scene tree.
func _ready() -> void:
	
	assert(attacker != null, "AttackComponent2D requires an attacker.")

	if attack_parent == null:
		attack_parent = get_tree().current_scene

	if attack_definition != null:
		if _use_timer():
			attack_cooldown_timer.wait_time = attack_definition.cooldown
		elif attack_definition.cooldown > 0:
			push_warning("Non-zero attack cooldown with no selected timer")
		

## Sets the attack input vector.
func set_attack_input(input: Vector2) -> void:
	_attack_input = input.normalized()

	if _attack_input.is_zero_approx():
		_attack_input = Vector2.ZERO
		return

	if can_attack:
		_try_attack()

## Called when the cooldown timer finishes.
func _on_attack_cooldown_timer_timeout() -> void:
	can_attack = true

	if _attack_input.is_zero_approx():
		attack_cooldown_timer.stop()
		return

	_try_attack()

## Attempts to perform the current attack.
func _try_attack() -> void:
	if attack_definition == null:
		return

	if not can_attack:
		return

	var direction: Vector2 = _get_attack_direction()

	if direction.is_zero_approx():
		return
	if _use_timer():
		can_attack = false
		attack_cooldown_timer.wait_time = attack_definition.cooldown
		attack_cooldown_timer.start()

	var origin_position: Vector2 = attacker.global_position + direction * attack_definition.spawn_distance
	var context: AttackContext2D = AttackContext2D.new(attacker, attack_parent, origin_position, direction)

	attack_definition.perform_attack(context)

## Gets the current attack direction.
func _get_attack_direction() -> Vector2:
	if _attack_input.is_zero_approx():
		return Vector2.ZERO

	if not use_cardinal_aim:
		return _attack_input.normalized()

	if abs(_attack_input.x) >= abs(_attack_input.y):
		return Vector2.LEFT if _attack_input.x <= 0.0 else Vector2.RIGHT

	return Vector2.UP if _attack_input.y <= 0.0 else Vector2.DOWN

## Whether or not we should use a timer
func _use_timer() -> bool:
	return attack_cooldown_timer != null and attack_definition.cooldown > 0
