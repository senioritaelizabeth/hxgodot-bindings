/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("Control.MouseBehaviorRecursive") #end @:is_bitfield(false) extern enum Control_MouseBehaviorRecursive {
	/**
		Inherits the [member mouse_behavior_recursive] from the parent control. If there is no parent control, this is the same as [constant MOUSE_BEHAVIOR_ENABLED].
	**/
	MOUSE_BEHAVIOR_INHERITED();
	/**
		Prevents the control from receiving mouse input. [method get_mouse_filter_with_override] will return [constant MOUSE_FILTER_IGNORE].
	**/
	MOUSE_BEHAVIOR_DISABLED();
	/**
		Allows the control to receive mouse input, depending on the [member mouse_filter]. This can be used to ignore the parent's [member mouse_behavior_recursive]. [method get_mouse_filter_with_override] will return the [member mouse_filter].
	**/
	MOUSE_BEHAVIOR_ENABLED();
}