/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("OpenXRCompositionLayer.EyeVisibility") #end @:is_bitfield(false) extern enum OpenXRCompositionLayer_EyeVisibility {
	/**
		The layer is visible to both the left and right eyes.
	**/
	EYE_VISIBILITY_BOTH();
	/**
		The layer is visible only to the left eye.
	**/
	EYE_VISIBILITY_LEFT();
	/**
		The layer is visible only to the right eye.
	**/
	EYE_VISIBILITY_RIGHT();
}