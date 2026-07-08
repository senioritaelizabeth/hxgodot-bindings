/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("RenderingServer.EnvironmentFogMode") #end @:is_bitfield(false) extern enum RenderingServer_EnvironmentFogMode {
	/**
		Use a physically-based fog model defined primarily by fog density.
	**/
	ENV_FOG_MODE_EXPONENTIAL();
	/**
		Use a simple fog model defined by start and end positions and a custom curve. While not physically accurate, this model can be useful when you need more artistic control.
	**/
	ENV_FOG_MODE_DEPTH();
}