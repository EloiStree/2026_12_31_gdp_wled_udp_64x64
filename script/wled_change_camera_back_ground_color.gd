class_name WledChangeCameraBackGroundColor
extends Node


@export var _camera_to_affect: Camera3D


func set_background_color(color: Color) -> void:
	if _camera_to_affect:
			_camera_to_affect.set_environment(Environment.new())
			_camera_to_affect.get_environment().background_color = color
			_camera_to_affect.get_environment().background_mode = Environment.BG_COLOR
