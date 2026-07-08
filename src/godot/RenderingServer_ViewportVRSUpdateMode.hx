/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("RenderingServer.ViewportVRSUpdateMode") #end @:is_bitfield(false) extern enum RenderingServer_ViewportVRSUpdateMode {
	/**
		The input texture for variable rate shading will not be processed.
	**/
	VIEWPORT_VRS_UPDATE_DISABLED();
	/**
		The input texture for variable rate shading will be processed once.
	**/
	VIEWPORT_VRS_UPDATE_ONCE();
	/**
		The input texture for variable rate shading will be processed each frame.
	**/
	VIEWPORT_VRS_UPDATE_ALWAYS();
	/**
		Represents the size of the [enum ViewportVRSUpdateMode] enum.
	**/
	VIEWPORT_VRS_UPDATE_MAX();
}