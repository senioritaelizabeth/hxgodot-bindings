/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("TextEdit.GutterType") #end @:is_bitfield(false) extern enum TextEdit_GutterType {
	/**
		When a gutter is set to string using [method set_gutter_type], it is used to contain text set via the [method set_line_gutter_text] method.
	**/
	GUTTER_TYPE_STRING();
	/**
		When a gutter is set to icon using [method set_gutter_type], it is used to contain an icon set via the [method set_line_gutter_icon] method.
	**/
	GUTTER_TYPE_ICON();
	/**
		When a gutter is set to custom using [method set_gutter_type], it is used to contain custom visuals controlled by a callback method set via the [method set_gutter_custom_draw] method.
	**/
	GUTTER_TYPE_CUSTOM();
}