/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("RichTextLabel.MetaUnderline") #end @:is_bitfield(false) extern enum RichTextLabel_MetaUnderline {
	/**
		Meta tag does not display an underline, even if [member meta_underlined] is [code]true[/code].
	**/
	META_UNDERLINE_NEVER();
	/**
		If [member meta_underlined] is [code]true[/code], meta tag always display an underline.
	**/
	META_UNDERLINE_ALWAYS();
	/**
		If [member meta_underlined] is [code]true[/code], meta tag display an underline when the mouse cursor is over it.
	**/
	META_UNDERLINE_ON_HOVER();
}