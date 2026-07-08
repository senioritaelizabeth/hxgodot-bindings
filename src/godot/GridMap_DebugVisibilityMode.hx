/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("GridMap.DebugVisibilityMode") #end @:is_bitfield(false) extern enum GridMap_DebugVisibilityMode {
	/**
		Hide the collisions debug shapes in the editor, and use the debug settings to determine their visibility in game (i.e. [member SceneTree.debug_collisions_hint] or [member SceneTree.debug_navigation_hint]).
	**/
	DEBUG_VISIBILITY_MODE_DEFAULT();
	/**
		Always show the collisions debug shapes.
	**/
	DEBUG_VISIBILITY_MODE_FORCE_SHOW();
	/**
		Always hide the collisions debug shapes.
	**/
	DEBUG_VISIBILITY_MODE_FORCE_HIDE();
}