/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("VirtualJoystick.JoystickMode") #end @:is_bitfield(false) extern enum VirtualJoystick_JoystickMode {
	/**
		The joystick doesn't move.
	**/
	JOYSTICK_FIXED();
	/**
		The joystick is moved to the initial touch position as long as it's within the joystick's bounds. It moves back to its original position when released.
	**/
	JOYSTICK_DYNAMIC();
	/**
		The joystick is moved to the initial touch position as long as it's within the joystick's bounds. It will follow the touch input if it goes outside the joystick's range. It moves back to its original position when released.
	**/
	JOYSTICK_FOLLOWING();
}