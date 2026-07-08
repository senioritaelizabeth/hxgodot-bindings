/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("XRBodyModifier3D.BodyUpdate") #end @:is_bitfield(true) extern enum XRBodyModifier3D_BodyUpdate {
	/**
		The skeleton's upper body joints are updated.
	**/
	BODY_UPDATE_UPPER_BODY();
	/**
		The skeleton's lower body joints are updated.
	**/
	BODY_UPDATE_LOWER_BODY();
	/**
		The skeleton's hand joints are updated.
	**/
	BODY_UPDATE_HANDS();
}