/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("ImageFormatLoader.LoaderFlags") #end @:is_bitfield(true) extern enum ImageFormatLoader_LoaderFlags {
	/**
		Default loading behavior. No processing is applied to the image.
	**/
	FLAG_NONE();
	/**
		If set, the image is converted from sRGB to linear encoding.
	**/
	FLAG_FORCE_LINEAR();
	/**
		If set, a predefined color map is applied to the image. Used when [member ResourceImporterTexture.editor/convert_colors_with_editor_theme] is [code]true[/code].
	**/
	FLAG_CONVERT_COLORS();
}