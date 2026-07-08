/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("AccessibilityServer.AccessibilityScrollHint") #end @:is_bitfield(false) extern enum AccessibilityServer_AccessibilityScrollHint {
	/**
		A preferred position for the node scrolled into view. Top-left edge of the scroll container.
	**/
	SCROLL_HINT_TOP_LEFT();
	/**
		A preferred position for the node scrolled into view. Bottom-right edge of the scroll container.
	**/
	SCROLL_HINT_BOTTOM_RIGHT();
	/**
		A preferred position for the node scrolled into view. Top edge of the scroll container.
	**/
	SCROLL_HINT_TOP_EDGE();
	/**
		A preferred position for the node scrolled into view. Bottom edge of the scroll container.
	**/
	SCROLL_HINT_BOTTOM_EDGE();
	/**
		A preferred position for the node scrolled into view. Left edge of the scroll container.
	**/
	SCROLL_HINT_LEFT_EDGE();
	/**
		A preferred position for the node scrolled into view. Right edge of the scroll container.
	**/
	SCROLL_HINT_RIGHT_EDGE();
}