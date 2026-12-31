class_name WledQuickLocalRotation
extends Node



@export var _rotation_speed_in_degree: float = 10.0
@export var _rotation_axis: Vector3 = Vector3(0, 1, 0)
@export var _node_to_rotate: Node3D
@export var _is_asking_to_rotate: bool = true



func set_rotatino_as_on_or_off(is_on: bool) -> void:
	_is_asking_to_rotate = is_on

func _process(delta: float) -> void:
	if _node_to_rotate:
		if _is_asking_to_rotate:
			var rotation_in_radian = deg_to_rad(_rotation_speed_in_degree) * delta
			_node_to_rotate.rotation += _rotation_axis * rotation_in_radian
