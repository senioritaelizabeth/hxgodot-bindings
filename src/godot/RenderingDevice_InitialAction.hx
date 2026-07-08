/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("RenderingDevice.InitialAction") #end @:is_bitfield(false) extern enum RenderingDevice_InitialAction {
	/**
		Load the previous contents of the framebuffer.
	**/
	INITIAL_ACTION_LOAD();
	/**
		Clear the whole framebuffer or its specified region.
	**/
	INITIAL_ACTION_CLEAR();
	/**
		Ignore the previous contents of the framebuffer. This is the fastest option if you'll overwrite all of the pixels and don't need to read any of them.
	**/
	INITIAL_ACTION_DISCARD();
	/**
		Represents the size of the [enum InitialAction] enum.
	**/
	INITIAL_ACTION_MAX();
	INITIAL_ACTION_CLEAR_REGION();
	INITIAL_ACTION_CLEAR_REGION_CONTINUE();
	INITIAL_ACTION_KEEP();
	INITIAL_ACTION_DROP();
	INITIAL_ACTION_CONTINUE();
}