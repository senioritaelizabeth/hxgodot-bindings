/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("RenderingDevice.FinalAction") #end @:is_bitfield(false) extern enum RenderingDevice_FinalAction {
	/**
		Store the result of the draw list in the framebuffer. This is generally what you want to do.
	**/
	FINAL_ACTION_STORE();
	/**
		Discard the contents of the framebuffer. This is the fastest option if you don't need to use the results of the draw list.
	**/
	FINAL_ACTION_DISCARD();
	/**
		Represents the size of the [enum FinalAction] enum.
	**/
	FINAL_ACTION_MAX();
	FINAL_ACTION_READ();
	FINAL_ACTION_CONTINUE();
}