/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("OpenXRHand.BoneUpdate") #end @:is_bitfield(false) extern enum OpenXRHand_BoneUpdate {
	/**
		The skeletons bones are fully updated (both position and rotation) to match the tracked bones.
	**/
	BONE_UPDATE_FULL();
	/**
		The skeletons bones are only rotated to align with the tracked bones, preserving bone length.
	**/
	BONE_UPDATE_ROTATION_ONLY();
	/**
		Maximum supported bone update mode.
	**/
	BONE_UPDATE_MAX();
}