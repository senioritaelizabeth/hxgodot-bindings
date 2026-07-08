/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("XRHandModifier3D.BoneUpdate") #end @:is_bitfield(false) extern enum XRHandModifier3D_BoneUpdate {
	/**
		The skeleton's bones are fully updated (both position and rotation) to match the tracked bones.
	**/
	BONE_UPDATE_FULL();
	/**
		The skeleton's bones are only rotated to align with the tracked bones, preserving bone length.
	**/
	BONE_UPDATE_ROTATION_ONLY();
	/**
		Represents the size of the [enum BoneUpdate] enum.
	**/
	BONE_UPDATE_MAX();
}