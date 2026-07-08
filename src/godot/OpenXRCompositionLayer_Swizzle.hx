/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("OpenXRCompositionLayer.Swizzle") #end @:is_bitfield(false) extern enum OpenXRCompositionLayer_Swizzle {
	/**
		Maps a color channel to the value of the red channel.
	**/
	SWIZZLE_RED();
	/**
		Maps a color channel to the value of the green channel.
	**/
	SWIZZLE_GREEN();
	/**
		Maps a color channel to the value of the blue channel.
	**/
	SWIZZLE_BLUE();
	/**
		Maps a color channel to the value of the alpha channel.
	**/
	SWIZZLE_ALPHA();
	/**
		Maps a color channel to the value of zero.
	**/
	SWIZZLE_ZERO();
	/**
		Maps a color channel to the value of one.
	**/
	SWIZZLE_ONE();
}