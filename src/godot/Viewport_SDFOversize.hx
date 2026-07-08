/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("Viewport.SDFOversize") #end @:is_bitfield(false) extern enum Viewport_SDFOversize {
	/**
		The signed distance field only covers the viewport's own rectangle.
	**/
	SDF_OVERSIZE_100_PERCENT();
	/**
		The signed distance field is expanded to cover 20% of the viewport's size around the borders.
	**/
	SDF_OVERSIZE_120_PERCENT();
	/**
		The signed distance field is expanded to cover 50% of the viewport's size around the borders.
	**/
	SDF_OVERSIZE_150_PERCENT();
	/**
		The signed distance field is expanded to cover 100% (double) of the viewport's size around the borders.
	**/
	SDF_OVERSIZE_200_PERCENT();
	/**
		Represents the size of the [enum SDFOversize] enum.
	**/
	SDF_OVERSIZE_MAX();
}