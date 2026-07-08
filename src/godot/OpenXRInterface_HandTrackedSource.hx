/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("OpenXRInterface.HandTrackedSource") #end @:is_bitfield(false) extern enum OpenXRInterface_HandTrackedSource {
	/**
		The source of hand tracking data is unknown (the extension is likely unsupported).
	**/
	HAND_TRACKED_SOURCE_UNKNOWN();
	/**
		The source of hand tracking is unobstructed, this means that an accurate method of hand tracking is used, e.g. optical hand tracking, data gloves, etc.
	**/
	HAND_TRACKED_SOURCE_UNOBSTRUCTED();
	/**
		The source of hand tracking is a controller, bone positions are inferred from controller inputs.
	**/
	HAND_TRACKED_SOURCE_CONTROLLER();
	/**
		Represents the size of the [enum HandTrackedSource] enum.
	**/
	HAND_TRACKED_SOURCE_MAX();
}