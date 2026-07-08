/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("AccessibilityServer.AccessibilityAction") #end @:is_bitfield(false) extern enum AccessibilityServer_AccessibilityAction {
	/**
		Single click action, callback argument is not set.
	**/
	ACTION_CLICK();
	/**
		Focus action, callback argument is not set.
	**/
	ACTION_FOCUS();
	/**
		Blur action, callback argument is not set.
	**/
	ACTION_BLUR();
	/**
		Collapse action, callback argument is not set.
	**/
	ACTION_COLLAPSE();
	/**
		Expand action, callback argument is not set.
	**/
	ACTION_EXPAND();
	/**
		Decrement action, callback argument is not set.
	**/
	ACTION_DECREMENT();
	/**
		Increment action, callback argument is not set.
	**/
	ACTION_INCREMENT();
	/**
		Hide tooltip action, callback argument is not set.
	**/
	ACTION_HIDE_TOOLTIP();
	/**
		Show tooltip action, callback argument is not set.
	**/
	ACTION_SHOW_TOOLTIP();
	/**
		Set text selection action, callback argument is set to [Dictionary] with the following keys:
		- [code]"start_element"[/code] accessibility element of the selection start.
		- [code]"start_char"[/code] character offset relative to the accessibility element of the selection start.
		- [code]"end_element"[/code] accessibility element of the selection end.
		- [code]"end_char"[/code] character offset relative to the accessibility element of the selection end.
	**/
	ACTION_SET_TEXT_SELECTION();
	/**
		Replace text action, callback argument is set to [String] with the replacement text.
	**/
	ACTION_REPLACE_SELECTED_TEXT();
	/**
		Scroll backward action, callback argument is not set.
	**/
	ACTION_SCROLL_BACKWARD();
	/**
		Scroll down action, callback argument is set to [enum AccessibilityScrollUnit].
	**/
	ACTION_SCROLL_DOWN();
	/**
		Scroll forward action, callback argument is not set.
	**/
	ACTION_SCROLL_FORWARD();
	/**
		Scroll left action, callback argument is set to [enum AccessibilityScrollUnit].
	**/
	ACTION_SCROLL_LEFT();
	/**
		Scroll right action, callback argument is set to [enum AccessibilityScrollUnit].
	**/
	ACTION_SCROLL_RIGHT();
	/**
		Scroll up action, callback argument is set to [enum AccessibilityScrollUnit].
	**/
	ACTION_SCROLL_UP();
	/**
		Scroll into view action, callback argument is set to [enum AccessibilityScrollHint].
	**/
	ACTION_SCROLL_INTO_VIEW();
	/**
		Scroll to point action, callback argument is set to [Vector2] with the relative point coordinates.
	**/
	ACTION_SCROLL_TO_POINT();
	/**
		Set scroll offset action, callback argument is set to [Vector2] with the scroll offset.
	**/
	ACTION_SET_SCROLL_OFFSET();
	/**
		Set value action, callback argument is set to [String] or number with the new value.
	**/
	ACTION_SET_VALUE();
	/**
		Show context menu action, callback argument is not set.
	**/
	ACTION_SHOW_CONTEXT_MENU();
	/**
		Custom action, callback argument is set to the integer action ID.
	**/
	ACTION_CUSTOM();
}