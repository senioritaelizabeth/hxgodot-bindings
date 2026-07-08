/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("AccessibilityServer.AccessibilityLiveMode") #end @:is_bitfield(false) extern enum AccessibilityServer_AccessibilityLiveMode {
	/**
		Indicates that updates to the live region should not be presented.
	**/
	LIVE_OFF();
	/**
		Indicates that updates to the live region should be presented at the next opportunity (for example at the end of speaking the current sentence).
	**/
	LIVE_POLITE();
	/**
		Indicates that updates to the live region have the highest priority and should be presented immediately.
	**/
	LIVE_ASSERTIVE();
}