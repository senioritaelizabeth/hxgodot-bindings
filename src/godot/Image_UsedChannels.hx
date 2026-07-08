/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("Image.UsedChannels") #end @:is_bitfield(false) extern enum Image_UsedChannels {
	/**
		The image only uses one channel for luminance (grayscale).
	**/
	USED_CHANNELS_L();
	/**
		The image uses two channels for luminance and alpha, respectively.
	**/
	USED_CHANNELS_LA();
	/**
		The image only uses the red channel.
	**/
	USED_CHANNELS_R();
	/**
		The image uses two channels for red and green.
	**/
	USED_CHANNELS_RG();
	/**
		The image uses three channels for red, green, and blue.
	**/
	USED_CHANNELS_RGB();
	/**
		The image uses four channels for red, green, blue, and alpha.
	**/
	USED_CHANNELS_RGBA();
}