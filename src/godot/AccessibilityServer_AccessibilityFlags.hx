/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("AccessibilityServer.AccessibilityFlags") #end @:is_bitfield(false) extern enum AccessibilityServer_AccessibilityFlags {
	/**
		Element is hidden for accessibility tools.
	**/
	FLAG_HIDDEN();
	/**
		Element supports multiple item selection.
	**/
	FLAG_MULTISELECTABLE();
	/**
		Element require user input.
	**/
	FLAG_REQUIRED();
	/**
		Element is a visited link.
	**/
	FLAG_VISITED();
	/**
		Element content is not ready (e.g. loading).
	**/
	FLAG_BUSY();
	/**
		Element is modal window.
	**/
	FLAG_MODAL();
	/**
		Element allows touches to be passed through when a screen reader is in touch exploration mode.
	**/
	FLAG_TOUCH_PASSTHROUGH();
	/**
		Element is text field with selectable but read-only text.
	**/
	FLAG_READONLY();
	/**
		Element is disabled.
	**/
	FLAG_DISABLED();
	/**
		Element clips children.
	**/
	FLAG_CLIPS_CHILDREN();
}