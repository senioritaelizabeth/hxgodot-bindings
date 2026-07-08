/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("EditorSpinSlider.ControlState") #end @:is_bitfield(false) extern enum EditorSpinSlider_ControlState {
	/**
		The type of control used will depend on the value of [member editing_integer]. Up-down arrows if [code]true[/code], a slider if [code]false[/code].
	**/
	CONTROL_STATE_DEFAULT();
	/**
		A slider will always be used, even if [member editing_integer] is enabled.
	**/
	CONTROL_STATE_PREFER_SLIDER();
	/**
		Neither the up-down arrows nor the slider will be shown.
	**/
	CONTROL_STATE_HIDE();
}