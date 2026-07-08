/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("RenderingDevice.AccelerationStructureGeometryFlagBits") #end @:is_bitfield(true) extern enum RenderingDevice_AccelerationStructureGeometryFlagBits {
	/**
		An opaque geometry does not invoke the any hit shaders.
	**/
	ACCELERATION_STRUCTURE_GEOMETRY_OPAQUE_BIT();
	/**
		This geometry only calls the any hit shader a single time for each primitive.
	**/
	ACCELERATION_STRUCTURE_GEOMETRY_NO_DUPLICATE_ANY_HIT_INVOCATION_BIT();
}