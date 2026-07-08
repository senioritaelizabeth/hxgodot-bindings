/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("RenderingDevice.AccelerationStructureFlagBits") #end @:is_bitfield(true) extern enum RenderingDevice_AccelerationStructureFlagBits {
	/**
		Allows the acceleration structure to be updated after it has been built.
	**/
	ACCELERATION_STRUCTURE_ALLOW_UPDATE_BIT();
	/**
		Allows the acceleration structure to be compacted to reduce memory usage after it has been built.
	**/
	ACCELERATION_STRUCTURE_ALLOW_COMPACTION_BIT();
	/**
		Prioritizes ray traversal performance over build performance when building the acceleration structure.
	**/
	ACCELERATION_STRUCTURE_PREFER_FAST_TRACE_BIT();
	/**
		Prioritizes build performance over ray traversal performance when building the acceleration structure.
	**/
	ACCELERATION_STRUCTURE_PREFER_FAST_BUILD_BIT();
	/**
		Reduces the memory usage of the acceleration structure, potentially at the cost of reduced ray traversal performance.
	**/
	ACCELERATION_STRUCTURE_LOW_MEMORY_BIT();
}