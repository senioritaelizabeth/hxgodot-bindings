/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("Viewport.SDFScale") #end @:is_bitfield(false) extern enum Viewport_SDFScale {
	/**
		The signed distance field is rendered at full resolution.
	**/
	SDF_SCALE_100_PERCENT();
	/**
		The signed distance field is rendered at half the resolution of this viewport.
	**/
	SDF_SCALE_50_PERCENT();
	/**
		The signed distance field is rendered at a quarter the resolution of this viewport.
	**/
	SDF_SCALE_25_PERCENT();
	/**
		Represents the size of the [enum SDFScale] enum.
	**/
	SDF_SCALE_MAX();
}