/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("Viewport.VRSUpdateMode") #end @:is_bitfield(false) extern enum Viewport_VRSUpdateMode {
	/**
		The input texture for variable rate shading will not be processed.
	**/
	VRS_UPDATE_DISABLED();
	/**
		The input texture for variable rate shading will be processed once.
	**/
	VRS_UPDATE_ONCE();
	/**
		The input texture for variable rate shading will be processed each frame.
	**/
	VRS_UPDATE_ALWAYS();
	/**
		Represents the size of the [enum VRSUpdateMode] enum.
	**/
	VRS_UPDATE_MAX();
}