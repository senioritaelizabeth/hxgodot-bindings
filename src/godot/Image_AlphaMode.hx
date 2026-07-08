/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("Image.AlphaMode") #end @:is_bitfield(false) extern enum Image_AlphaMode {
	/**
		Image is fully opaque. It does not store alpha data.
	**/
	ALPHA_NONE();
	/**
		Image stores either fully opaque or fully transparent pixels. Also known as punchthrough alpha.
	**/
	ALPHA_BIT();
	/**
		Image stores alpha data with values varying between [code]0.0[/code] and [code]1.0[/code].
	**/
	ALPHA_BLEND();
}