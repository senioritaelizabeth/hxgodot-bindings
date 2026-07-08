/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("XRBodyTracker.BodyFlags") #end @:is_bitfield(true) extern enum XRBodyTracker_BodyFlags {
	/**
		Upper body tracking supported.
	**/
	BODY_FLAG_UPPER_BODY_SUPPORTED();
	/**
		Lower body tracking supported.
	**/
	BODY_FLAG_LOWER_BODY_SUPPORTED();
	/**
		Hand tracking supported.
	**/
	BODY_FLAG_HANDS_SUPPORTED();
}