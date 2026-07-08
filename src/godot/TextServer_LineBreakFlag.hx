/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("TextServer.LineBreakFlag") #end @:is_bitfield(true) extern enum TextServer_LineBreakFlag {
	/**
		Do not break the line.
	**/
	BREAK_NONE();
	/**
		Break the line at the line mandatory break characters (e.g. [code]"\n"[/code]).
	**/
	BREAK_MANDATORY();
	/**
		Break the line between the words.
	**/
	BREAK_WORD_BOUND();
	/**
		Break the line between any unconnected graphemes.
	**/
	BREAK_GRAPHEME_BOUND();
	/**
		Should be used only in conjunction with [constant BREAK_WORD_BOUND], break the line between any unconnected graphemes, if it's impossible to break it between the words.
	**/
	BREAK_ADAPTIVE();
	/**
		Remove edge spaces from the broken line segments.
	**/
	BREAK_TRIM_EDGE_SPACES();
	/**
		Subtract first line indentation width from all lines after the first one.
	**/
	BREAK_TRIM_INDENT();
	/**
		Remove spaces and line break characters from the start of broken line segments.
		E.g, after line breaking, the second segment of the following text [code]test  \n  next[/code], is [code]next[/code] if the flag is set, and [code]  next[/code] if it is not.
	**/
	BREAK_TRIM_START_EDGE_SPACES();
	/**
		Remove spaces and line break characters from the end of broken line segments.
		E.g, after line breaking, the first segment of the following text [code]test  \n  next[/code], is [code]test[/code] if the flag is set, and [code]test  \n[/code] if it is not.
	**/
	BREAK_TRIM_END_EDGE_SPACES();
}