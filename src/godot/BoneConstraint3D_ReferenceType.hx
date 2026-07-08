/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("BoneConstraint3D.ReferenceType") #end @:is_bitfield(false) extern enum BoneConstraint3D_ReferenceType {
	/**
		The reference target is a bone. In this case, the reference target spaces is local space.
	**/
	REFERENCE_TYPE_BONE();
	/**
		The reference target is a [Node3D]. In this case, the reference target spaces is model space.
		In other words, the reference target's coordinates are treated as if it were placed directly under [Skeleton3D] which parent of the [BoneConstraint3D].
	**/
	REFERENCE_TYPE_NODE();
}