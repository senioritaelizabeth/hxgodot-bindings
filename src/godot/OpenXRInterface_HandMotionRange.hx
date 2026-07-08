/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("OpenXRInterface.HandMotionRange") #end @:is_bitfield(false) extern enum OpenXRInterface_HandMotionRange {
	/**
		Full hand range, if user closes their hands, we make a full fist.
	**/
	HAND_MOTION_RANGE_UNOBSTRUCTED();
	/**
		Conform to controller, if user closes their hands, the tracked data conforms to the shape of the controller.
	**/
	HAND_MOTION_RANGE_CONFORM_TO_CONTROLLER();
	/**
		Maximum value for the motion range enum.
	**/
	HAND_MOTION_RANGE_MAX();
}