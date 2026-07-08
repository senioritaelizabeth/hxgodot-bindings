/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("XRBodyTracker.JointFlags") #end @:is_bitfield(true) extern enum XRBodyTracker_JointFlags {
	/**
		The joint's orientation data is valid.
	**/
	JOINT_FLAG_ORIENTATION_VALID();
	/**
		The joint's orientation is actively tracked. May not be set if tracking has been temporarily lost.
	**/
	JOINT_FLAG_ORIENTATION_TRACKED();
	/**
		The joint's position data is valid.
	**/
	JOINT_FLAG_POSITION_VALID();
	/**
		The joint's position is actively tracked. May not be set if tracking has been temporarily lost.
	**/
	JOINT_FLAG_POSITION_TRACKED();
}