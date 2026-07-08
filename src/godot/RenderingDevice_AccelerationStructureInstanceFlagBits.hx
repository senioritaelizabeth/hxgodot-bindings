/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("RenderingDevice.AccelerationStructureInstanceFlagBits") #end @:is_bitfield(true) extern enum RenderingDevice_AccelerationStructureInstanceFlagBits {
	/**
		Disables triangle face culling for this instance during ray traversal.
	**/
	ACCELERATION_STRUCTURE_INSTANCE_TRIANGLE_FACING_CULL_DISABLE_BIT();
	/**
		Flips the triangle facing direction for this instance during ray traversal.
	**/
	ACCELERATION_STRUCTURE_INSTANCE_TRIANGLE_FLIP_FACING_BIT();
	/**
		Forces all geometries in this instance to be treated as opaque, preventing any hit shaders from being invoked.
	**/
	ACCELERATION_STRUCTURE_INSTANCE_FORCE_OPAQUE_BIT();
	/**
		Forces all geometries in this instance to be treated as non-opaque, allowing any hit shaders to be invoked.
	**/
	ACCELERATION_STRUCTURE_INSTANCE_FORCE_NO_OPAQUE_BIT();
}