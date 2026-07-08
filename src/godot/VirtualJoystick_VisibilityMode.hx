/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("VirtualJoystick.VisibilityMode") #end @:is_bitfield(false) extern enum VirtualJoystick_VisibilityMode {
	/**
		The joystick is always visible.
	**/
	VISIBILITY_ALWAYS();
	/**
		The joystick is only visible when being touched.
	**/
	VISIBILITY_WHEN_TOUCHED();
}