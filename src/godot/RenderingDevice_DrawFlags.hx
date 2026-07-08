/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("RenderingDevice.DrawFlags") #end @:is_bitfield(true) extern enum RenderingDevice_DrawFlags {
	/**
		Do not clear or ignore any attachments.
	**/
	DRAW_DEFAULT_ALL();
	/**
		Clear the first color attachment.
	**/
	DRAW_CLEAR_COLOR_0();
	/**
		Clear the second color attachment.
	**/
	DRAW_CLEAR_COLOR_1();
	/**
		Clear the third color attachment.
	**/
	DRAW_CLEAR_COLOR_2();
	/**
		Clear the fourth color attachment.
	**/
	DRAW_CLEAR_COLOR_3();
	/**
		Clear the fifth color attachment.
	**/
	DRAW_CLEAR_COLOR_4();
	/**
		Clear the sixth color attachment.
	**/
	DRAW_CLEAR_COLOR_5();
	/**
		Clear the seventh color attachment.
	**/
	DRAW_CLEAR_COLOR_6();
	/**
		Clear the eighth color attachment.
	**/
	DRAW_CLEAR_COLOR_7();
	/**
		Mask for clearing all color attachments.
	**/
	DRAW_CLEAR_COLOR_MASK();
	/**
		Clear all color attachments.
	**/
	DRAW_CLEAR_COLOR_ALL();
	/**
		Ignore the previous contents of the first color attachment.
	**/
	DRAW_IGNORE_COLOR_0();
	/**
		Ignore the previous contents of the second color attachment.
	**/
	DRAW_IGNORE_COLOR_1();
	/**
		Ignore the previous contents of the third color attachment.
	**/
	DRAW_IGNORE_COLOR_2();
	/**
		Ignore the previous contents of the fourth color attachment.
	**/
	DRAW_IGNORE_COLOR_3();
	/**
		Ignore the previous contents of the fifth color attachment.
	**/
	DRAW_IGNORE_COLOR_4();
	/**
		Ignore the previous contents of the sixth color attachment.
	**/
	DRAW_IGNORE_COLOR_5();
	/**
		Ignore the previous contents of the seventh color attachment.
	**/
	DRAW_IGNORE_COLOR_6();
	/**
		Ignore the previous contents of the eighth color attachment.
	**/
	DRAW_IGNORE_COLOR_7();
	/**
		Mask for ignoring all the previous contents of the color attachments.
	**/
	DRAW_IGNORE_COLOR_MASK();
	/**
		Ignore the previous contents of all color attachments.
	**/
	DRAW_IGNORE_COLOR_ALL();
	/**
		Clear the depth attachment.
	**/
	DRAW_CLEAR_DEPTH();
	/**
		Ignore the previous contents of the depth attachment.
	**/
	DRAW_IGNORE_DEPTH();
	/**
		Clear the stencil attachment.
	**/
	DRAW_CLEAR_STENCIL();
	/**
		Ignore the previous contents of the stencil attachment.
	**/
	DRAW_IGNORE_STENCIL();
	/**
		Clear all attachments.
	**/
	DRAW_CLEAR_ALL();
	/**
		Ignore the previous contents of all attachments.
	**/
	DRAW_IGNORE_ALL();
}