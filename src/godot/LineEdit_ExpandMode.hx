/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("LineEdit.ExpandMode") #end @:is_bitfield(false) extern enum LineEdit_ExpandMode {
	/**
		Use the original size for the right icon.
	**/
	EXPAND_MODE_ORIGINAL_SIZE();
	/**
		Scale the right icon's size to match the size of the text.
	**/
	EXPAND_MODE_FIT_TO_TEXT();
	/**
		Scale the right icon to fit the LineEdit.
	**/
	EXPAND_MODE_FIT_TO_LINE_EDIT();
}