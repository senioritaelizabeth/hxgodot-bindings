/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("SplitContainer.DraggerVisibility") #end @:is_bitfield(false) extern enum SplitContainer_DraggerVisibility {
	/**
		The split dragger icon is always visible when [theme_item autohide] is [code]false[/code], otherwise visible only when the cursor hovers it.
		The size of the grabber icon determines the minimum [theme_item separation].
		The dragger icon is automatically hidden if the length of the grabber icon is longer than the split bar.
	**/
	DRAGGER_VISIBLE();
	/**
		The split dragger icon is never visible regardless of the value of [theme_item autohide].
		The size of the grabber icon determines the minimum [theme_item separation].
	**/
	DRAGGER_HIDDEN();
	/**
		The split dragger icon is not visible, and the split bar is collapsed to zero thickness.
	**/
	DRAGGER_HIDDEN_COLLAPSED();
}