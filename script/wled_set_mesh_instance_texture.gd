class_name WledSetMeshInstanceTexture
extends Node



@export var _mesh_instance_to_affect: MeshInstance3D
@export var _material_index: int



func set_texture(texture: Texture2D) -> void:
	if _mesh_instance_to_affect:
		var material := _mesh_instance_to_affect.get_active_material(
			_material_index) as StandardMaterial3D
		if material:
			material.albedo_texture = texture
			
