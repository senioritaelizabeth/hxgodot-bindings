/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("ItemList.ScrollHintMode") #end @:is_bitfield(false) extern enum ItemList_ScrollHintMode {
	/**
		Scroll hints will never be shown.
	**/
	SCROLL_HINT_MODE_DISABLED();
	/**
		Scroll hints will be shown at the top and bottom.
	**/
	SCROLL_HINT_MODE_BOTH();
	/**
		Only the top scroll hint will be shown.
	**/
	SCROLL_HINT_MODE_TOP();
	/**
		Only the bottom scroll hint will be shown.
	**/
	SCROLL_HINT_MODE_BOTTOM();
}