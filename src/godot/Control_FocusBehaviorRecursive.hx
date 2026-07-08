/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("Control.FocusBehaviorRecursive") #end @:is_bitfield(false) extern enum Control_FocusBehaviorRecursive {
	/**
		Inherits the [member focus_behavior_recursive] from the parent control. If there is no parent control, this is the same as [constant FOCUS_BEHAVIOR_ENABLED].
	**/
	FOCUS_BEHAVIOR_INHERITED();
	/**
		Prevents the control from getting focused. [method get_focus_mode_with_override] will return [constant FOCUS_NONE].
	**/
	FOCUS_BEHAVIOR_DISABLED();
	/**
		Allows the control to be focused, depending on the [member focus_mode]. This can be used to ignore the parent's [member focus_behavior_recursive]. [method get_focus_mode_with_override] will return the [member focus_mode].
	**/
	FOCUS_BEHAVIOR_ENABLED();
}