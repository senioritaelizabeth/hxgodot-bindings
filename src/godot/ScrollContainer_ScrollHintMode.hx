/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("ScrollContainer.ScrollHintMode") #end @:is_bitfield(false) extern enum ScrollContainer_ScrollHintMode {
	/**
		Scroll hints will never be shown.
	**/
	SCROLL_HINT_MODE_DISABLED();
	/**
		Scroll hints will be shown at the top and bottom (if vertical), or left and right (if horizontal).
	**/
	SCROLL_HINT_MODE_ALL();
	/**
		Scroll hints will be shown at the top (if vertical), or the left (if horizontal).
	**/
	SCROLL_HINT_MODE_TOP_AND_LEFT();
	/**
		Scroll hints will be shown at the bottom (if horizontal), or the right (if horizontal).
	**/
	SCROLL_HINT_MODE_BOTTOM_AND_RIGHT();
}