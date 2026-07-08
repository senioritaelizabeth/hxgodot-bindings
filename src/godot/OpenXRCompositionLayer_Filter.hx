/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("OpenXRCompositionLayer.Filter") #end @:is_bitfield(false) extern enum OpenXRCompositionLayer_Filter {
	/**
		Perform nearest-neighbor filtering when sampling the texture.
	**/
	FILTER_NEAREST();
	/**
		Perform linear filtering when sampling the texture.
	**/
	FILTER_LINEAR();
	/**
		Perform cubic filtering when sampling the texture.
	**/
	FILTER_CUBIC();
}