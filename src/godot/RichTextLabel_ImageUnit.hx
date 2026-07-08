/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("RichTextLabel.ImageUnit") #end @:is_bitfield(false) extern enum RichTextLabel_ImageUnit {
	/**
		Images drawn with this unit will be in pixels.
	**/
	IMAGE_UNIT_PIXEL();
	/**
		Images drawn with this unit will be in percentages of the control width.
	**/
	IMAGE_UNIT_PERCENT();
	/**
		Images drawn with this unit will be in percentages of the surrounding font size.
	**/
	IMAGE_UNIT_EM();
}