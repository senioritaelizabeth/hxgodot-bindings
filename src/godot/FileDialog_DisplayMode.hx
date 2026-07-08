/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("FileDialog.DisplayMode") #end @:is_bitfield(false) extern enum FileDialog_DisplayMode {
	/**
		The dialog displays files as a grid of thumbnails. Use [theme_item thumbnail_size] to adjust their size.
	**/
	DISPLAY_THUMBNAILS();
	/**
		The dialog displays files as a list of filenames.
	**/
	DISPLAY_LIST();
}