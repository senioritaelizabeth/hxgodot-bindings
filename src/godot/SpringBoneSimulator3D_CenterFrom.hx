/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("SpringBoneSimulator3D.CenterFrom") #end @:is_bitfield(false) extern enum SpringBoneSimulator3D_CenterFrom {
	/**
		The world origin is defined as center.
	**/
	CENTER_FROM_WORLD_ORIGIN();
	/**
		The [Node3D] specified by [method set_center_node] is defined as center.
		If [Node3D] is not found, the parent [Skeleton3D] is treated as center.
	**/
	CENTER_FROM_NODE();
	/**
		The bone pose origin of the parent [Skeleton3D] specified by [method set_center_bone] is defined as center.
		If [Node3D] is not found, the parent [Skeleton3D] is treated as center.
	**/
	CENTER_FROM_BONE();
}