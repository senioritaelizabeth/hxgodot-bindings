/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("XRHandTracker.HandJointFlags") #end @:is_bitfield(true) extern enum XRHandTracker_HandJointFlags {
	/**
		The hand joint's orientation data is valid.
	**/
	HAND_JOINT_FLAG_ORIENTATION_VALID();
	/**
		The hand joint's orientation is actively tracked. May not be set if tracking has been temporarily lost.
	**/
	HAND_JOINT_FLAG_ORIENTATION_TRACKED();
	/**
		The hand joint's position data is valid.
	**/
	HAND_JOINT_FLAG_POSITION_VALID();
	/**
		The hand joint's position is actively tracked. May not be set if tracking has been temporarily lost.
	**/
	HAND_JOINT_FLAG_POSITION_TRACKED();
	/**
		The hand joint's linear velocity data is valid.
	**/
	HAND_JOINT_FLAG_LINEAR_VELOCITY_VALID();
	/**
		The hand joint's angular velocity data is valid.
	**/
	HAND_JOINT_FLAG_ANGULAR_VELOCITY_VALID();
}