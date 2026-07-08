/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("XRHandTracker.HandTrackingSource") #end @:is_bitfield(false) extern enum XRHandTracker_HandTrackingSource {
	/**
		The source of hand tracking data is unknown.
	**/
	HAND_TRACKING_SOURCE_UNKNOWN();
	/**
		The source of hand tracking data is unobstructed, meaning that an accurate method of hand tracking is used. These include optical hand tracking, data gloves, etc.
	**/
	HAND_TRACKING_SOURCE_UNOBSTRUCTED();
	/**
		The source of hand tracking data is a controller, meaning that joint positions are inferred from controller inputs.
	**/
	HAND_TRACKING_SOURCE_CONTROLLER();
	/**
		No hand tracking data is tracked, this either means the hand is obscured, the controller is turned off, or tracking is not supported for the current input type.
	**/
	HAND_TRACKING_SOURCE_NOT_TRACKED();
	/**
		Represents the size of the [enum HandTrackingSource] enum.
	**/
	HAND_TRACKING_SOURCE_MAX();
}