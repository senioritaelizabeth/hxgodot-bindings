/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	CodeEdit is a specialized [TextEdit] designed for editing plain text code files. It has many features commonly found in code editors such as line numbers, line folding, code completion, indent management, and string/comment management.
	[b]Note:[/b] Regardless of locale, [CodeEdit] will by default always use left-to-right text direction to correctly display source code.
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(false) @:is_instantiable(true) @:api_type("core") @:is_resource(false) @:is_node(true) extern class CodeEdit extends godot.TextEdit {
	public function new();
#if use_properties
	/**
		Set when a validated word from [signal symbol_validate] is clicked, the [signal symbol_lookup] should be emitted.
	**/
	@:index(null)
	@:getter("is_symbol_lookup_on_click_enabled")
	@:setter("set_symbol_lookup_on_click_enabled")
	public var symbol_lookup_on_click(get, set) : Bool;
#else

	/**
		Set when a validated word from [signal symbol_validate] is clicked, the [signal symbol_lookup] should be emitted.
	**/
	@:index(null)
	@:getter("is_symbol_lookup_on_click_enabled")
	@:setter("set_symbol_lookup_on_click_enabled")
	public var symbol_lookup_on_click : Bool;
#end
#if use_properties
	/**
		If [code]true[/code], the [signal symbol_hovered] signal is emitted when hovering over a word.
	**/
	@:index(null)
	@:getter("is_symbol_tooltip_on_hover_enabled")
	@:setter("set_symbol_tooltip_on_hover_enabled")
	public var symbol_tooltip_on_hover(get, set) : Bool;
#else

	/**
		If [code]true[/code], the [signal symbol_hovered] signal is emitted when hovering over a word.
	**/
	@:index(null)
	@:getter("is_symbol_tooltip_on_hover_enabled")
	@:setter("set_symbol_tooltip_on_hover_enabled")
	public var symbol_tooltip_on_hover : Bool;
#end
#if use_properties
	/**
		If [code]true[/code], lines can be folded. Otherwise, line folding methods like [method fold_line] will not work and [method can_fold_line] will always return [code]false[/code]. See [member gutters_draw_fold_gutter].
	**/
	@:index(null)
	@:getter("is_line_folding_enabled")
	@:setter("set_line_folding_enabled")
	public var line_folding(get, set) : Bool;
#else

	/**
		If [code]true[/code], lines can be folded. Otherwise, line folding methods like [method fold_line] will not work and [method can_fold_line] will always return [code]false[/code]. See [member gutters_draw_fold_gutter].
	**/
	@:index(null)
	@:getter("is_line_folding_enabled")
	@:setter("set_line_folding_enabled")
	public var line_folding : Bool;
#end
#if !use_properties
	/**
		Draws vertical lines at the provided columns. The first entry is considered a main hard guideline and is drawn more prominently.
	**/
	@:index(null)
	@:getter("get_line_length_guidelines")
	@:setter("set_line_length_guidelines")
	public var line_length_guidelines : godot.PackedInt32Array;
#end
#if use_properties
	/**
		If [code]true[/code], breakpoints are drawn in the gutter. This gutter is shared with bookmarks and executing lines. Clicking the gutter will toggle the breakpoint for the line, see [method set_line_as_breakpoint].
	**/
	@:index(null)
	@:getter("is_drawing_breakpoints_gutter")
	@:setter("set_draw_breakpoints_gutter")
	public var gutters_draw_breakpoints_gutter(get, set) : Bool;
#else

	/**
		If [code]true[/code], breakpoints are drawn in the gutter. This gutter is shared with bookmarks and executing lines. Clicking the gutter will toggle the breakpoint for the line, see [method set_line_as_breakpoint].
	**/
	@:index(null)
	@:getter("is_drawing_breakpoints_gutter")
	@:setter("set_draw_breakpoints_gutter")
	public var gutters_draw_breakpoints_gutter : Bool;
#end
#if use_properties
	/**
		If [code]true[/code], bookmarks are drawn in the gutter. This gutter is shared with breakpoints and executing lines. See [method set_line_as_bookmarked].
	**/
	@:index(null)
	@:getter("is_drawing_bookmarks_gutter")
	@:setter("set_draw_bookmarks_gutter")
	public var gutters_draw_bookmarks(get, set) : Bool;
#else

	/**
		If [code]true[/code], bookmarks are drawn in the gutter. This gutter is shared with breakpoints and executing lines. See [method set_line_as_bookmarked].
	**/
	@:index(null)
	@:getter("is_drawing_bookmarks_gutter")
	@:setter("set_draw_bookmarks_gutter")
	public var gutters_draw_bookmarks : Bool;
#end
#if use_properties
	/**
		If [code]true[/code], executing lines are marked in the gutter. This gutter is shared with breakpoints and bookmarks. See [method set_line_as_executing].
	**/
	@:index(null)
	@:getter("is_drawing_executing_lines_gutter")
	@:setter("set_draw_executing_lines_gutter")
	public var gutters_draw_executing_lines(get, set) : Bool;
#else

	/**
		If [code]true[/code], executing lines are marked in the gutter. This gutter is shared with breakpoints and bookmarks. See [method set_line_as_executing].
	**/
	@:index(null)
	@:getter("is_drawing_executing_lines_gutter")
	@:setter("set_draw_executing_lines_gutter")
	public var gutters_draw_executing_lines : Bool;
#end
#if use_properties
	/**
		If [code]true[/code], the line number gutter is drawn. Line numbers start at [code]1[/code] and are incremented for each line of text. Clicking and dragging in the line number gutter will select entire lines of text.
	**/
	@:index(null)
	@:getter("is_draw_line_numbers_enabled")
	@:setter("set_draw_line_numbers")
	public var gutters_draw_line_numbers(get, set) : Bool;
#else

	/**
		If [code]true[/code], the line number gutter is drawn. Line numbers start at [code]1[/code] and are incremented for each line of text. Clicking and dragging in the line number gutter will select entire lines of text.
	**/
	@:index(null)
	@:getter("is_draw_line_numbers_enabled")
	@:setter("set_draw_line_numbers")
	public var gutters_draw_line_numbers : Bool;
#end
#if use_properties
	/**
		If [code]true[/code], line numbers drawn in the gutter are zero padded based on the total line count. Requires [member gutters_draw_line_numbers] to be set to [code]true[/code].
	**/
	@:index(null)
	@:getter("is_line_numbers_zero_padded")
	@:setter("set_line_numbers_zero_padded")
	public var gutters_zero_pad_line_numbers(get, set) : Bool;
#else

	/**
		If [code]true[/code], line numbers drawn in the gutter are zero padded based on the total line count. Requires [member gutters_draw_line_numbers] to be set to [code]true[/code].
	**/
	@:index(null)
	@:getter("is_line_numbers_zero_padded")
	@:setter("set_line_numbers_zero_padded")
	public var gutters_zero_pad_line_numbers : Bool;
#end
#if use_properties
	/**
		The minimum width in digits reserved for the line number gutter.
	**/
	@:index(null)
	@:getter("get_line_numbers_min_digits")
	@:setter("set_line_numbers_min_digits")
	public var gutters_line_numbers_min_digits(get, set) : Int;
#else

	/**
		The minimum width in digits reserved for the line number gutter.
	**/
	@:index(null)
	@:getter("get_line_numbers_min_digits")
	@:setter("set_line_numbers_min_digits")
	public var gutters_line_numbers_min_digits : Int;
#end
#if use_properties
	/**
		If [code]true[/code], the fold gutter is drawn. In this gutter, the [theme_item can_fold_code_region] icon is drawn for each foldable line (see [method can_fold_line]) and the [theme_item folded_code_region] icon is drawn for each folded line (see [method is_line_folded]). These icons can be clicked to toggle the fold state, see [method toggle_foldable_line]. [member line_folding] must be [code]true[/code] to show icons.
	**/
	@:index(null)
	@:getter("is_drawing_fold_gutter")
	@:setter("set_draw_fold_gutter")
	public var gutters_draw_fold_gutter(get, set) : Bool;
#else

	/**
		If [code]true[/code], the fold gutter is drawn. In this gutter, the [theme_item can_fold_code_region] icon is drawn for each foldable line (see [method can_fold_line]) and the [theme_item folded_code_region] icon is drawn for each folded line (see [method is_line_folded]). These icons can be clicked to toggle the fold state, see [method toggle_foldable_line]. [member line_folding] must be [code]true[/code] to show icons.
	**/
	@:index(null)
	@:getter("is_drawing_fold_gutter")
	@:setter("set_draw_fold_gutter")
	public var gutters_draw_fold_gutter : Bool;
#end
#if !use_properties
	/**
		Sets the string delimiters. All existing string delimiters will be removed.
	**/
	@:index(null)
	@:getter("get_string_delimiters")
	@:setter("set_string_delimiters")
	public var delimiter_strings : godot.PackedStringArray;
#end
#if !use_properties
	/**
		Sets the comment delimiters. All existing comment delimiters will be removed.
	**/
	@:index(null)
	@:getter("get_comment_delimiters")
	@:setter("set_comment_delimiters")
	public var delimiter_comments : godot.PackedStringArray;
#end
#if use_properties
	/**
		If [code]true[/code], the [member ProjectSettings.input/ui_text_completion_query] action requests code completion. To handle it, see [method _request_code_completion] or [signal code_completion_requested].
	**/
	@:index(null)
	@:getter("is_code_completion_enabled")
	@:setter("set_code_completion_enabled")
	public var code_completion_enabled(get, set) : Bool;
#else

	/**
		If [code]true[/code], the [member ProjectSettings.input/ui_text_completion_query] action requests code completion. To handle it, see [method _request_code_completion] or [signal code_completion_requested].
	**/
	@:index(null)
	@:getter("is_code_completion_enabled")
	@:setter("set_code_completion_enabled")
	public var code_completion_enabled : Bool;
#end
#if !use_properties
	/**
		Sets prefixes that will trigger code completion.
	**/
	@:index(null)
	@:getter("get_code_completion_prefixes")
	@:setter("set_code_completion_prefixes")
	public var code_completion_prefixes : godot.PackedStringArray;
#end
#if use_properties
	/**
		Size of the tabulation indent (one [kbd]Tab[/kbd] press) in characters. If [member indent_use_spaces] is enabled the number of spaces to use.
	**/
	@:index(null)
	@:getter("get_indent_size")
	@:setter("set_indent_size")
	public var indent_size(get, set) : Int;
#else

	/**
		Size of the tabulation indent (one [kbd]Tab[/kbd] press) in characters. If [member indent_use_spaces] is enabled the number of spaces to use.
	**/
	@:index(null)
	@:getter("get_indent_size")
	@:setter("set_indent_size")
	public var indent_size : Int;
#end
#if use_properties
	/**
		Use spaces instead of tabs for indentation.
	**/
	@:index(null)
	@:getter("is_indent_using_spaces")
	@:setter("set_indent_using_spaces")
	public var indent_use_spaces(get, set) : Bool;
#else

	/**
		Use spaces instead of tabs for indentation.
	**/
	@:index(null)
	@:getter("is_indent_using_spaces")
	@:setter("set_indent_using_spaces")
	public var indent_use_spaces : Bool;
#end
#if use_properties
	/**
		If [code]true[/code], an extra indent is automatically inserted when a new line is added and a prefix in [member indent_automatic_prefixes] is found. If a brace pair opening key is found, the matching closing brace will be moved to another new line (see [member auto_brace_completion_pairs]).
	**/
	@:index(null)
	@:getter("is_auto_indent_enabled")
	@:setter("set_auto_indent_enabled")
	public var indent_automatic(get, set) : Bool;
#else

	/**
		If [code]true[/code], an extra indent is automatically inserted when a new line is added and a prefix in [member indent_automatic_prefixes] is found. If a brace pair opening key is found, the matching closing brace will be moved to another new line (see [member auto_brace_completion_pairs]).
	**/
	@:index(null)
	@:getter("is_auto_indent_enabled")
	@:setter("set_auto_indent_enabled")
	public var indent_automatic : Bool;
#end
#if !use_properties
	/**
		Prefixes to trigger an automatic indent. Used when [member indent_automatic] is set to [code]true[/code].
	**/
	@:index(null)
	@:getter("get_auto_indent_prefixes")
	@:setter("set_auto_indent_prefixes")
	public var indent_automatic_prefixes : godot.PackedStringArray;
#end
#if use_properties
	/**
		If [code]true[/code], uses [member auto_brace_completion_pairs] to automatically insert the closing brace when the opening brace is inserted by typing or autocompletion. Also automatically removes the closing brace when using backspace on the opening brace.
	**/
	@:index(null)
	@:getter("is_auto_brace_completion_enabled")
	@:setter("set_auto_brace_completion_enabled")
	public var auto_brace_completion_enabled(get, set) : Bool;
#else

	/**
		If [code]true[/code], uses [member auto_brace_completion_pairs] to automatically insert the closing brace when the opening brace is inserted by typing or autocompletion. Also automatically removes the closing brace when using backspace on the opening brace.
	**/
	@:index(null)
	@:getter("is_auto_brace_completion_enabled")
	@:setter("set_auto_brace_completion_enabled")
	public var auto_brace_completion_enabled : Bool;
#end
#if use_properties
	/**
		If [code]true[/code], highlights brace pairs when the caret is on either one, using [member auto_brace_completion_pairs]. If matching, the pairs will be underlined. If a brace is unmatched, it is colored with [theme_item brace_mismatch_color].
	**/
	@:index(null)
	@:getter("is_highlight_matching_braces_enabled")
	@:setter("set_highlight_matching_braces_enabled")
	public var auto_brace_completion_highlight_matching(get, set) : Bool;
#else

	/**
		If [code]true[/code], highlights brace pairs when the caret is on either one, using [member auto_brace_completion_pairs]. If matching, the pairs will be underlined. If a brace is unmatched, it is colored with [theme_item brace_mismatch_color].
	**/
	@:index(null)
	@:getter("is_highlight_matching_braces_enabled")
	@:setter("set_highlight_matching_braces_enabled")
	public var auto_brace_completion_highlight_matching : Bool;
#end
#if use_properties
	/**
		Sets the brace pairs to be autocompleted. For each entry in the dictionary, the key is the opening brace and the value is the closing brace that matches it. A brace is a [String] made of symbols. See [member auto_brace_completion_enabled] and [member auto_brace_completion_highlight_matching].
	**/
	@:index(null)
	@:getter("get_auto_brace_completion_pairs")
	@:setter("set_auto_brace_completion_pairs")
	@:reassignOnSubfieldEdit(set_auto_brace_completion_pairs_impl)
	public var auto_brace_completion_pairs(get, set) : godot.Dictionary;
#else

	/**
		Sets the brace pairs to be autocompleted. For each entry in the dictionary, the key is the opening brace and the value is the closing brace that matches it. A brace is a [String] made of symbols. See [member auto_brace_completion_enabled] and [member auto_brace_completion_highlight_matching].
	**/
	@:index(null)
	@:getter("get_auto_brace_completion_pairs")
	@:setter("set_auto_brace_completion_pairs")
	public var auto_brace_completion_pairs : godot.Dictionary;
#end
	/**
		Override this method to define how the selected entry should be inserted. If [param replace] is [code]true[/code], any existing text should be replaced.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("_confirm_code_completion")
	public function _confirm_code_completion(replace:Bool):Void;
	/**
		Override this method to define what happens when the user requests code completion. If [param force] is [code]true[/code], any checks should be bypassed.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("_request_code_completion")
	public function _request_code_completion(force:Bool):Void;
	/**
		Override this method to define what items in [param candidates] should be displayed.
		Both [param candidates] and the return is an [Array] of [Dictionary], see [method get_code_completion_option] for [Dictionary] content.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(2560709669.)
	@:hash_compatibility(null)
	@:nativeName("_filter_code_completion_candidates")
	public function _filter_code_completion_candidates(candidates:Array<godot.Dictionary>):Array<godot.Dictionary>;
#if use_properties
	public extern inline function set_indent_size(v: Int): Int {
		set_indent_size_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_indent_size")
	@:native("set_indent_size")
	@:argMeta(0, ":meta"("int32"))
	public function set_indent_size_impl(@:meta("int32") size:Int):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_indent_size")
	@:argMeta(0, ":meta"("int32"))
	public function set_indent_size(@:meta("int32") size:Int):Void;

#end
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_indent_size")
	public function get_indent_size():Int;
#if use_properties
	public extern inline function set_indent_use_spaces(v: Bool): Bool {
		set_indent_use_spaces_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_indent_using_spaces")
	@:native("set_indent_use_spaces")
	public function set_indent_use_spaces_impl(use_spaces:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_indent_using_spaces")
	@:native("set_indent_using_spaces")
	public function set_indent_use_spaces(use_spaces:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_indent_using_spaces")
	@:native("is_indent_using_spaces")
	public function get_indent_use_spaces():Bool;
#if use_properties
	public extern inline function set_indent_automatic(v: Bool): Bool {
		set_indent_automatic_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_auto_indent_enabled")
	@:native("set_indent_automatic")
	public function set_indent_automatic_impl(enable:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_auto_indent_enabled")
	@:native("set_auto_indent_enabled")
	public function set_indent_automatic(enable:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_auto_indent_enabled")
	@:native("is_auto_indent_enabled")
	public function get_indent_automatic():Bool;
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(381264803)
	@:hash_compatibility(null)
	@:nativeName("set_auto_indent_prefixes")
	public function set_auto_indent_prefixes(prefixes:Array<String>):Void;
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3995934104.)
	@:hash_compatibility(null)
	@:nativeName("get_auto_indent_prefixes")
	public function get_auto_indent_prefixes():Array<String>;
	/**
		If there is no selection, indentation is inserted at the caret. Otherwise, the selected lines are indented like [method indent_lines]. Equivalent to the [member ProjectSettings.input/ui_text_indent] action. The indentation characters used depend on [member indent_use_spaces] and [member indent_size].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("do_indent")
	public function do_indent():Void;
	/**
		Indents all lines that are selected or have a caret on them. Uses spaces or a tab depending on [member indent_use_spaces]. See [method unindent_lines].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("indent_lines")
	public function indent_lines():Void;
	/**
		Unindents all lines that are selected or have a caret on them. Uses spaces or a tab depending on [member indent_use_spaces]. Equivalent to the [member ProjectSettings.input/ui_text_dedent] action. See [method indent_lines].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("unindent_lines")
	public function unindent_lines():Void;
	/**
		Converts the indents of lines between [param from_line] and [param to_line] to tabs or spaces as set by [member indent_use_spaces].
		Values of [code]-1[/code] convert the entire text.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(423910286)
	@:hash_compatibility(null)
	@:nativeName("convert_indent")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(0, ":default_value"("-1"))
	#if gdscript @:argMeta(0, ":noNullPad"("-1")) #end
	@:argMeta(1, ":meta"("int32"))
	@:argMeta(1, ":default_value"("-1"))
	#if gdscript @:argMeta(1, ":noNullPad"("-1")) #end
	public function convert_indent(@:meta("int32") @:default_value("-1") #if gdscript @:noNullPad("-1") #end from_line:Int = -1, @:meta("int32") @:default_value("-1") #if gdscript @:noNullPad("-1") #end to_line:Int = -1):Void;
#if use_properties
	public extern inline function set_auto_brace_completion_enabled(v: Bool): Bool {
		set_auto_brace_completion_enabled_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_auto_brace_completion_enabled")
	@:native("set_auto_brace_completion_enabled")
	public function set_auto_brace_completion_enabled_impl(enable:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_auto_brace_completion_enabled")
	public function set_auto_brace_completion_enabled(enable:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_auto_brace_completion_enabled")
	@:native("is_auto_brace_completion_enabled")
	public function get_auto_brace_completion_enabled():Bool;
#if use_properties
	public extern inline function set_auto_brace_completion_highlight_matching(v: Bool): Bool {
		set_auto_brace_completion_highlight_matching_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_highlight_matching_braces_enabled")
	@:native("set_auto_brace_completion_highlight_matching")
	public function set_auto_brace_completion_highlight_matching_impl(enable:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_highlight_matching_braces_enabled")
	@:native("set_highlight_matching_braces_enabled")
	public function set_auto_brace_completion_highlight_matching(enable:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_highlight_matching_braces_enabled")
	@:native("is_highlight_matching_braces_enabled")
	public function get_auto_brace_completion_highlight_matching():Bool;
	/**
		Adds a brace pair.
		Both the start and end keys must be symbols. Only the start key has to be unique.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3186203200.)
	@:hash_compatibility(null)
	@:nativeName("add_auto_brace_completion_pair")
	public function add_auto_brace_completion_pair(start_key:String, end_key:String):Void;
#if use_properties
	public extern inline function set_auto_brace_completion_pairs(v: godot.Dictionary): godot.Dictionary {
		set_auto_brace_completion_pairs_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4155329257.)
	@:hash_compatibility(null)
	@:nativeName("set_auto_brace_completion_pairs")
	@:native("set_auto_brace_completion_pairs")
	public function set_auto_brace_completion_pairs_impl(pairs:godot.Dictionary):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4155329257.)
	@:hash_compatibility(null)
	@:nativeName("set_auto_brace_completion_pairs")
	public function set_auto_brace_completion_pairs(pairs:godot.Dictionary):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3102165223.)
	@:hash_compatibility(null)
	@:nativeName("get_auto_brace_completion_pairs")
	public function get_auto_brace_completion_pairs():godot.Dictionary;
	/**
		Returns [code]true[/code] if open key [param open_key] exists.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3927539163.)
	@:hash_compatibility(null)
	@:nativeName("has_auto_brace_completion_open_key")
	public function has_auto_brace_completion_open_key(open_key:String):Bool;
	/**
		Returns [code]true[/code] if close key [param close_key] exists.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3927539163.)
	@:hash_compatibility(null)
	@:nativeName("has_auto_brace_completion_close_key")
	public function has_auto_brace_completion_close_key(close_key:String):Bool;
	/**
		Gets the matching auto brace close key for [param open_key].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3135753539.)
	@:hash_compatibility(null)
	@:nativeName("get_auto_brace_completion_close_key")
	public function get_auto_brace_completion_close_key(open_key:String):String;
#if use_properties
	public extern inline function set_gutters_draw_breakpoints_gutter(v: Bool): Bool {
		set_gutters_draw_breakpoints_gutter_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_draw_breakpoints_gutter")
	@:native("set_gutters_draw_breakpoints_gutter")
	public function set_gutters_draw_breakpoints_gutter_impl(enable:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_draw_breakpoints_gutter")
	@:native("set_draw_breakpoints_gutter")
	public function set_gutters_draw_breakpoints_gutter(enable:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_drawing_breakpoints_gutter")
	@:native("is_drawing_breakpoints_gutter")
	public function get_gutters_draw_breakpoints_gutter():Bool;
#if use_properties
	public extern inline function set_gutters_draw_bookmarks(v: Bool): Bool {
		set_gutters_draw_bookmarks_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_draw_bookmarks_gutter")
	@:native("set_gutters_draw_bookmarks")
	public function set_gutters_draw_bookmarks_impl(enable:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_draw_bookmarks_gutter")
	@:native("set_draw_bookmarks_gutter")
	public function set_gutters_draw_bookmarks(enable:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_drawing_bookmarks_gutter")
	@:native("is_drawing_bookmarks_gutter")
	public function get_gutters_draw_bookmarks():Bool;
#if use_properties
	public extern inline function set_gutters_draw_executing_lines(v: Bool): Bool {
		set_gutters_draw_executing_lines_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_draw_executing_lines_gutter")
	@:native("set_gutters_draw_executing_lines")
	public function set_gutters_draw_executing_lines_impl(enable:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_draw_executing_lines_gutter")
	@:native("set_draw_executing_lines_gutter")
	public function set_gutters_draw_executing_lines(enable:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_drawing_executing_lines_gutter")
	@:native("is_drawing_executing_lines_gutter")
	public function get_gutters_draw_executing_lines():Bool;
	/**
		Sets the given line as a breakpoint. If [code]true[/code] and [member gutters_draw_breakpoints_gutter] is [code]true[/code], draws the [theme_item breakpoint] icon in the gutter for this line. See [method get_breakpointed_lines] and [method is_line_breakpointed].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(300928843)
	@:hash_compatibility(null)
	@:nativeName("set_line_as_breakpoint")
	@:argMeta(0, ":meta"("int32"))
	public function set_line_as_breakpoint(@:meta("int32") line:Int, breakpointed:Bool):Void;
	/**
		Returns [code]true[/code] if the given line is breakpointed. See [method set_line_as_breakpoint].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1116898809)
	@:hash_compatibility(null)
	@:nativeName("is_line_breakpointed")
	@:argMeta(0, ":meta"("int32"))
	public function is_line_breakpointed(@:meta("int32") line:Int):Bool;
	/**
		Clears all breakpointed lines.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("clear_breakpointed_lines")
	public function clear_breakpointed_lines():Void;
	/**
		Gets all breakpointed lines.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1930428628)
	@:hash_compatibility(null)
	@:nativeName("get_breakpointed_lines")
	public function get_breakpointed_lines():godot.PackedInt32Array;
	/**
		Sets the given line as bookmarked. If [code]true[/code] and [member gutters_draw_bookmarks] is [code]true[/code], draws the [theme_item bookmark] icon in the gutter for this line. See [method get_bookmarked_lines] and [method is_line_bookmarked].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(300928843)
	@:hash_compatibility(null)
	@:nativeName("set_line_as_bookmarked")
	@:argMeta(0, ":meta"("int32"))
	public function set_line_as_bookmarked(@:meta("int32") line:Int, bookmarked:Bool):Void;
	/**
		Returns [code]true[/code] if the given line is bookmarked. See [method set_line_as_bookmarked].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1116898809)
	@:hash_compatibility(null)
	@:nativeName("is_line_bookmarked")
	@:argMeta(0, ":meta"("int32"))
	public function is_line_bookmarked(@:meta("int32") line:Int):Bool;
	/**
		Clears all bookmarked lines.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("clear_bookmarked_lines")
	public function clear_bookmarked_lines():Void;
	/**
		Gets all bookmarked lines.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1930428628)
	@:hash_compatibility(null)
	@:nativeName("get_bookmarked_lines")
	public function get_bookmarked_lines():godot.PackedInt32Array;
	/**
		Sets the given line as executing. If [code]true[/code] and [member gutters_draw_executing_lines] is [code]true[/code], draws the [theme_item executing_line] icon in the gutter for this line. See [method get_executing_lines] and [method is_line_executing].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(300928843)
	@:hash_compatibility(null)
	@:nativeName("set_line_as_executing")
	@:argMeta(0, ":meta"("int32"))
	public function set_line_as_executing(@:meta("int32") line:Int, executing:Bool):Void;
	/**
		Returns [code]true[/code] if the given line is marked as executing. See [method set_line_as_executing].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1116898809)
	@:hash_compatibility(null)
	@:nativeName("is_line_executing")
	@:argMeta(0, ":meta"("int32"))
	public function is_line_executing(@:meta("int32") line:Int):Bool;
	/**
		Clears all executed lines.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("clear_executing_lines")
	public function clear_executing_lines():Void;
	/**
		Gets all executing lines.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1930428628)
	@:hash_compatibility(null)
	@:nativeName("get_executing_lines")
	public function get_executing_lines():godot.PackedInt32Array;
#if use_properties
	public extern inline function set_gutters_draw_line_numbers(v: Bool): Bool {
		set_gutters_draw_line_numbers_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_draw_line_numbers")
	@:native("set_gutters_draw_line_numbers")
	public function set_gutters_draw_line_numbers_impl(enable:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_draw_line_numbers")
	@:native("set_draw_line_numbers")
	public function set_gutters_draw_line_numbers(enable:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_draw_line_numbers_enabled")
	@:native("is_draw_line_numbers_enabled")
	public function get_gutters_draw_line_numbers():Bool;
#if use_properties
	public extern inline function set_gutters_zero_pad_line_numbers(v: Bool): Bool {
		set_gutters_zero_pad_line_numbers_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_line_numbers_zero_padded")
	@:native("set_gutters_zero_pad_line_numbers")
	public function set_gutters_zero_pad_line_numbers_impl(enable:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_line_numbers_zero_padded")
	@:native("set_line_numbers_zero_padded")
	public function set_gutters_zero_pad_line_numbers(enable:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_line_numbers_zero_padded")
	@:native("is_line_numbers_zero_padded")
	public function get_gutters_zero_pad_line_numbers():Bool;
#if use_properties
	public extern inline function set_gutters_line_numbers_min_digits(v: Int): Int {
		set_gutters_line_numbers_min_digits_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_line_numbers_min_digits")
	@:native("set_gutters_line_numbers_min_digits")
	@:argMeta(0, ":meta"("int32"))
	public function set_gutters_line_numbers_min_digits_impl(@:meta("int32") count:Int):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_line_numbers_min_digits")
	@:native("set_line_numbers_min_digits")
	@:argMeta(0, ":meta"("int32"))
	public function set_gutters_line_numbers_min_digits(@:meta("int32") count:Int):Void;

#end
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_line_numbers_min_digits")
	@:native("get_line_numbers_min_digits")
	public function get_gutters_line_numbers_min_digits():Int;
#if use_properties
	public extern inline function set_gutters_draw_fold_gutter(v: Bool): Bool {
		set_gutters_draw_fold_gutter_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_draw_fold_gutter")
	@:native("set_gutters_draw_fold_gutter")
	public function set_gutters_draw_fold_gutter_impl(enable:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_draw_fold_gutter")
	@:native("set_draw_fold_gutter")
	public function set_gutters_draw_fold_gutter(enable:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_drawing_fold_gutter")
	@:native("is_drawing_fold_gutter")
	public function get_gutters_draw_fold_gutter():Bool;
#if use_properties
	public extern inline function set_line_folding(v: Bool): Bool {
		set_line_folding_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_line_folding_enabled")
	@:native("set_line_folding")
	public function set_line_folding_impl(enabled:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_line_folding_enabled")
	@:native("set_line_folding_enabled")
	public function set_line_folding(enabled:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_line_folding_enabled")
	@:native("is_line_folding_enabled")
	public function get_line_folding():Bool;
	/**
		Returns [code]true[/code] if the given line is foldable. A line is foldable if it is the start of a valid code region (see [method get_code_region_start_tag]), if it is the start of a comment or string block, or if the next non-empty line is more indented (see [method TextEdit.get_indent_level]).
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1116898809)
	@:hash_compatibility(null)
	@:nativeName("can_fold_line")
	@:argMeta(0, ":meta"("int32"))
	public function can_fold_line(@:meta("int32") line:Int):Bool;
	/**
		Folds the given line, if possible (see [method can_fold_line]).
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("fold_line")
	@:argMeta(0, ":meta"("int32"))
	public function fold_line(@:meta("int32") line:Int):Void;
	/**
		Unfolds the given line if it is folded or if it is hidden under a folded line.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("unfold_line")
	@:argMeta(0, ":meta"("int32"))
	public function unfold_line(@:meta("int32") line:Int):Void;
	/**
		Folds all lines that are possible to be folded (see [method can_fold_line]).
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("fold_all_lines")
	public function fold_all_lines():Void;
	/**
		Unfolds all lines that are folded.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("unfold_all_lines")
	public function unfold_all_lines():Void;
	/**
		Toggle the folding of the code block at the given line.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("toggle_foldable_line")
	@:argMeta(0, ":meta"("int32"))
	public function toggle_foldable_line(@:meta("int32") line:Int):Void;
	/**
		Toggle the folding of the code block on all lines with a caret on them.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("toggle_foldable_lines_at_carets")
	public function toggle_foldable_lines_at_carets():Void;
	/**
		Returns [code]true[/code] if the given line is folded. See [method fold_line].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1116898809)
	@:hash_compatibility(null)
	@:nativeName("is_line_folded")
	@:argMeta(0, ":meta"("int32"))
	public function is_line_folded(@:meta("int32") line:Int):Bool;
	/**
		Returns all lines that are currently folded.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3995934104.)
	@:hash_compatibility(null)
	@:nativeName("get_folded_lines")
	public function get_folded_lines():Array<Int>;
	/**
		Creates a new code region with the selection. At least one single line comment delimiter have to be defined (see [method add_comment_delimiter]).
		A code region is a part of code that is highlighted when folded and can help organize your script.
		Code region start and end tags can be customized (see [method set_code_region_tags]).
		Code regions are delimited using start and end tags (respectively [code]region[/code] and [code]endregion[/code] by default) preceded by one line comment delimiter. (eg. [code]#region[/code] and [code]#endregion[/code])
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("create_code_region")
	public function create_code_region():Void;
	/**
		Returns the code region start tag (without comment delimiter).
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(201670096)
	@:hash_compatibility(null)
	@:nativeName("get_code_region_start_tag")
	public function get_code_region_start_tag():String;
	/**
		Returns the code region end tag (without comment delimiter).
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(201670096)
	@:hash_compatibility(null)
	@:nativeName("get_code_region_end_tag")
	public function get_code_region_end_tag():String;
	/**
		Sets the code region start and end tags (without comment delimiter).
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(708800718)
	@:hash_compatibility(null)
	@:nativeName("set_code_region_tags")
	@:argMeta(0, ":default_value"("\"region\""))
	#if gdscript @:argMeta(0, ":noNullPad"("\"region\"")) #end
	@:argMeta(1, ":default_value"("\"endregion\""))
	#if gdscript @:argMeta(1, ":noNullPad"("\"endregion\"")) #end
	public function set_code_region_tags(@:default_value("\"region\"") #if gdscript @:noNullPad("\"region\"") #end start:String = "\"region\"", @:default_value("\"endregion\"") #if gdscript @:noNullPad("\"endregion\"") #end end:String = "\"endregion\""):Void;
	/**
		Returns [code]true[/code] if the given line is a code region start. See [method set_code_region_tags].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1116898809)
	@:hash_compatibility(null)
	@:nativeName("is_line_code_region_start")
	@:argMeta(0, ":meta"("int32"))
	public function is_line_code_region_start(@:meta("int32") line:Int):Bool;
	/**
		Returns [code]true[/code] if the given line is a code region end. See [method set_code_region_tags].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1116898809)
	@:hash_compatibility(null)
	@:nativeName("is_line_code_region_end")
	@:argMeta(0, ":meta"("int32"))
	public function is_line_code_region_end(@:meta("int32") line:Int):Bool;
	/**
		Defines a string delimiter from [param start_key] to [param end_key]. Both keys should be symbols, and [param start_key] must not be shared with other delimiters.
		If [param line_only] is [code]true[/code] or [param end_key] is an empty [String], the region does not carry over to the next line.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3146098955.)
	@:hash_compatibility(null)
	@:nativeName("add_string_delimiter")
	@:argMeta(2, ":default_value"("false"))
	#if gdscript @:argMeta(2, ":noNullPad"("false")) #end
	public function add_string_delimiter(start_key:String, end_key:String, @:default_value("false") #if gdscript @:noNullPad("false") #end line_only:Bool = false):Void;
	/**
		Removes the string delimiter with [param start_key].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(83702148)
	@:hash_compatibility(null)
	@:nativeName("remove_string_delimiter")
	public function remove_string_delimiter(start_key:String):Void;
	/**
		Returns [code]true[/code] if string [param start_key] exists.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3927539163.)
	@:hash_compatibility(null)
	@:nativeName("has_string_delimiter")
	public function has_string_delimiter(start_key:String):Bool;
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(381264803)
	@:hash_compatibility(null)
	@:nativeName("set_string_delimiters")
	public function set_string_delimiters(string_delimiters:Array<String>):Void;
	/**
		Removes all string delimiters.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("clear_string_delimiters")
	public function clear_string_delimiters():Void;
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3995934104.)
	@:hash_compatibility(null)
	@:nativeName("get_string_delimiters")
	public function get_string_delimiters():Array<String>;
	/**
		Returns the delimiter index if [param line] [param column] is in a string. If [param column] is not provided, will return the delimiter index if the entire [param line] is a string. Otherwise [code]-1[/code].
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(688195400)
	@:hash_compatibility([3294126239.])
	@:nativeName("is_in_string")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	@:argMeta(1, ":default_value"("-1"))
	#if gdscript @:argMeta(1, ":noNullPad"("-1")) #end
	public function is_in_string(@:meta("int32") line:Int, @:meta("int32") @:default_value("-1") #if gdscript @:noNullPad("-1") #end column:Int = -1):Int;
	/**
		Adds a comment delimiter from [param start_key] to [param end_key]. Both keys should be symbols, and [param start_key] must not be shared with other delimiters.
		If [param line_only] is [code]true[/code] or [param end_key] is an empty [String], the region does not carry over to the next line.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3146098955.)
	@:hash_compatibility(null)
	@:nativeName("add_comment_delimiter")
	@:argMeta(2, ":default_value"("false"))
	#if gdscript @:argMeta(2, ":noNullPad"("false")) #end
	public function add_comment_delimiter(start_key:String, end_key:String, @:default_value("false") #if gdscript @:noNullPad("false") #end line_only:Bool = false):Void;
	/**
		Removes the comment delimiter with [param start_key].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(83702148)
	@:hash_compatibility(null)
	@:nativeName("remove_comment_delimiter")
	public function remove_comment_delimiter(start_key:String):Void;
	/**
		Returns [code]true[/code] if comment [param start_key] exists.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3927539163.)
	@:hash_compatibility(null)
	@:nativeName("has_comment_delimiter")
	public function has_comment_delimiter(start_key:String):Bool;
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(381264803)
	@:hash_compatibility(null)
	@:nativeName("set_comment_delimiters")
	public function set_comment_delimiters(comment_delimiters:Array<String>):Void;
	/**
		Removes all comment delimiters.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("clear_comment_delimiters")
	public function clear_comment_delimiters():Void;
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3995934104.)
	@:hash_compatibility(null)
	@:nativeName("get_comment_delimiters")
	public function get_comment_delimiters():Array<String>;
	/**
		Returns delimiter index if [param line] [param column] is in a comment. If [param column] is not provided, will return delimiter index if the entire [param line] is a comment. Otherwise [code]-1[/code].
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(688195400)
	@:hash_compatibility([3294126239.])
	@:nativeName("is_in_comment")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	@:argMeta(1, ":default_value"("-1"))
	#if gdscript @:argMeta(1, ":noNullPad"("-1")) #end
	public function is_in_comment(@:meta("int32") line:Int, @:meta("int32") @:default_value("-1") #if gdscript @:noNullPad("-1") #end column:Int = -1):Int;
	/**
		Gets the start key for a string or comment region index.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(844755477)
	@:hash_compatibility(null)
	@:nativeName("get_delimiter_start_key")
	@:argMeta(0, ":meta"("int32"))
	public function get_delimiter_start_key(@:meta("int32") delimiter_index:Int):String;
	/**
		Gets the end key for a string or comment region index.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(844755477)
	@:hash_compatibility(null)
	@:nativeName("get_delimiter_end_key")
	@:argMeta(0, ":meta"("int32"))
	public function get_delimiter_end_key(@:meta("int32") delimiter_index:Int):String;
	/**
		If [param line] [param column] is in a string or comment, returns the start position of the region. If not or no start could be found, both [Vector2] values will be [code]-1[/code].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3016396712.)
	@:hash_compatibility(null)
	@:nativeName("get_delimiter_start_position")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	public function get_delimiter_start_position(@:meta("int32") line:Int, @:meta("int32") column:Int):godot.Vector2;
	/**
		If [param line] [param column] is in a string or comment, returns the end position of the region. If not or no end could be found, both [Vector2] values will be [code]-1[/code].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3016396712.)
	@:hash_compatibility(null)
	@:nativeName("get_delimiter_end_position")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	public function get_delimiter_end_position(@:meta("int32") line:Int, @:meta("int32") column:Int):godot.Vector2;
	/**
		Sets the code hint text. Pass an empty string to clear.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(83702148)
	@:hash_compatibility(null)
	@:nativeName("set_code_hint")
	public function set_code_hint(code_hint:String):Void;
	/**
		If [code]true[/code], the code hint will draw below the main caret. If [code]false[/code], the code hint will draw above the main caret. See [method set_code_hint].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_code_hint_draw_below")
	public function set_code_hint_draw_below(draw_below:Bool):Void;
	/**
		Returns the full text with char [code]0xFFFF[/code] at the caret location.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(201670096)
	@:hash_compatibility(null)
	@:nativeName("get_text_for_code_completion")
	public function get_text_for_code_completion():String;
	/**
		Emits [signal code_completion_requested], if [param force] is [code]true[/code] will bypass all checks. Otherwise will check that the caret is in a word or in front of a prefix. Will ignore the request if all current options are of type file path, node path, or signal.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(107499316)
	@:hash_compatibility(null)
	@:nativeName("request_code_completion")
	@:argMeta(0, ":default_value"("false"))
	#if gdscript @:argMeta(0, ":noNullPad"("false")) #end
	public function request_code_completion(@:default_value("false") #if gdscript @:noNullPad("false") #end force:Bool = false):Void;
	/**
		Submits an item to the queue of potential candidates for the autocomplete menu. Call [method update_code_completion_options] to update the list.
		[param location] indicates location of the option relative to the location of the code completion query. See [enum CodeEdit.CodeCompletionLocation] for how to set this value.
		[b]Note:[/b] This list will replace all current candidates.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3944379502.)
	@:hash_compatibility([947964390, 1629240608])
	@:nativeName("add_code_completion_option")
	@:argMeta(3, ":default_value"("Color(1, 1, 1, 1)"))
	#if gdscript @:argMeta(3, ":noNullPad"("Color(1, 1, 1, 1)")) #end
	@:argMeta(4, ":default_value"("null"))
	#if gdscript @:argMeta(4, ":noNullPad"("null")) #end
	@:argMeta(5, ":default_value"("null"))
	#if gdscript @:argMeta(5, ":noNullPad"("null")) #end
	@:argMeta(6, ":meta"("int32"))
	@:argMeta(6, ":default_value"("1024"))
	#if gdscript @:argMeta(6, ":noNullPad"("1024")) #end
	public function add_code_completion_option(type:godot.CodeEdit_CodeCompletionKind, display_text:String, insert_text:String, @:default_value("Color(1, 1, 1, 1)") #if gdscript @:noNullPad("Color(1, 1, 1, 1)") #end ?text_color:godot.Color, @:default_value("null") #if gdscript @:noNullPad("null") #end icon:godot.Resource = null, @:default_value("null") #if gdscript @:noNullPad("null") #end value:Dynamic = null, @:meta("int32") @:default_value("1024") #if gdscript @:noNullPad("1024") #end location:Int = 1024):Void;
	/**
		Submits all completion options added with [method add_code_completion_option]. Will try to force the autocomplete menu to popup, if [param force] is [code]true[/code].
		[b]Note:[/b] This will replace all current candidates.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("update_code_completion_options")
	public function update_code_completion_options(force:Bool):Void;
	/**
		Gets all completion options, see [method get_code_completion_option] for return content.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3995934104.)
	@:hash_compatibility(null)
	@:nativeName("get_code_completion_options")
	public function get_code_completion_options():Array<godot.Dictionary>;
	/**
		Gets the completion option at [param index]. The return [Dictionary] has the following key-values:
		[code]kind[/code]: [enum CodeCompletionKind]
		[code]display_text[/code]: Text that is shown on the autocomplete menu.
		[code]insert_text[/code]: Text that is to be inserted when this item is selected.
		[code]font_color[/code]: Color of the text on the autocomplete menu.
		[code]icon[/code]: Icon to draw on the autocomplete menu.
		[code]default_value[/code]: Value of the symbol.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3485342025.)
	@:hash_compatibility(null)
	@:nativeName("get_code_completion_option")
	@:argMeta(0, ":meta"("int32"))
	public function get_code_completion_option(@:meta("int32") index:Int):godot.Dictionary;
	/**
		Gets the index of the current selected completion option.
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_code_completion_selected_index")
	public function get_code_completion_selected_index():Int;
	/**
		Sets the current selected completion option.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_code_completion_selected_index")
	@:argMeta(0, ":meta"("int32"))
	public function set_code_completion_selected_index(@:meta("int32") index:Int):Void;
	/**
		Inserts the selected entry into the text. If [param replace] is [code]true[/code], any existing text is replaced rather than merged.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(107499316)
	@:hash_compatibility(null)
	@:nativeName("confirm_code_completion")
	@:argMeta(0, ":default_value"("false"))
	#if gdscript @:argMeta(0, ":noNullPad"("false")) #end
	public function confirm_code_completion(@:default_value("false") #if gdscript @:noNullPad("false") #end replace:Bool = false):Void;
	/**
		Cancels the autocomplete menu.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("cancel_code_completion")
	public function cancel_code_completion():Void;
#if use_properties
	public extern inline function set_code_completion_enabled(v: Bool): Bool {
		set_code_completion_enabled_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_code_completion_enabled")
	@:native("set_code_completion_enabled")
	public function set_code_completion_enabled_impl(enable:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_code_completion_enabled")
	public function set_code_completion_enabled(enable:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_code_completion_enabled")
	@:native("is_code_completion_enabled")
	public function get_code_completion_enabled():Bool;
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(381264803)
	@:hash_compatibility(null)
	@:nativeName("set_code_completion_prefixes")
	public function set_code_completion_prefixes(prefixes:Array<String>):Void;
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3995934104.)
	@:hash_compatibility(null)
	@:nativeName("get_code_completion_prefixes")
	public function get_code_completion_prefixes():Array<String>;
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(381264803)
	@:hash_compatibility(null)
	@:nativeName("set_line_length_guidelines")
	public function set_line_length_guidelines(guideline_columns:Array<Int>):Void;
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3995934104.)
	@:hash_compatibility(null)
	@:nativeName("get_line_length_guidelines")
	public function get_line_length_guidelines():Array<Int>;
#if use_properties
	public extern inline function set_symbol_lookup_on_click(v: Bool): Bool {
		set_symbol_lookup_on_click_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_symbol_lookup_on_click_enabled")
	@:native("set_symbol_lookup_on_click")
	public function set_symbol_lookup_on_click_impl(enable:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_symbol_lookup_on_click_enabled")
	@:native("set_symbol_lookup_on_click_enabled")
	public function set_symbol_lookup_on_click(enable:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_symbol_lookup_on_click_enabled")
	@:native("is_symbol_lookup_on_click_enabled")
	public function get_symbol_lookup_on_click():Bool;
	/**
		Returns the full text with char [code]0xFFFF[/code] at the cursor location.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(201670096)
	@:hash_compatibility([2841200299.])
	@:nativeName("get_text_for_symbol_lookup")
	public function get_text_for_symbol_lookup():String;
	/**
		Returns the full text with char [code]0xFFFF[/code] at the specified location.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1391810591)
	@:hash_compatibility(null)
	@:nativeName("get_text_with_cursor_char")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	public function get_text_with_cursor_char(@:meta("int32") line:Int, @:meta("int32") column:Int):String;
	/**
		Sets the symbol emitted by [signal symbol_validate] as a valid lookup.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_symbol_lookup_word_as_valid")
	public function set_symbol_lookup_word_as_valid(valid:Bool):Void;
#if use_properties
	public extern inline function set_symbol_tooltip_on_hover(v: Bool): Bool {
		set_symbol_tooltip_on_hover_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_symbol_tooltip_on_hover_enabled")
	@:native("set_symbol_tooltip_on_hover")
	public function set_symbol_tooltip_on_hover_impl(enable:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_symbol_tooltip_on_hover_enabled")
	@:native("set_symbol_tooltip_on_hover_enabled")
	public function set_symbol_tooltip_on_hover(enable:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_symbol_tooltip_on_hover_enabled")
	@:native("is_symbol_tooltip_on_hover_enabled")
	public function get_symbol_tooltip_on_hover():Bool;
	/**
		Moves all lines up that are selected or have a caret on them.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("move_lines_up")
	public function move_lines_up():Void;
	/**
		Moves all lines down that are selected or have a caret on them.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("move_lines_down")
	public function move_lines_down():Void;
	/**
		Deletes all lines that are selected or have a caret on them.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("delete_lines")
	public function delete_lines():Void;
	/**
		Joins all selected lines or lines containing a caret with their next line. Whitespace in between will be removed. If the next line has content, the [param line_ending] will be inserted in between.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4063782979.)
	@:hash_compatibility(null)
	@:nativeName("join_lines")
	@:argMeta(0, ":default_value"("\" \""))
	#if gdscript @:argMeta(0, ":noNullPad"("\" \"")) #end
	public function join_lines(@:default_value("\" \"") #if gdscript @:noNullPad("\" \"") #end line_ending:String = "\" \""):Void;
	/**
		Duplicates all selected text and duplicates all lines with a caret on them.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("duplicate_selection")
	public function duplicate_selection():Void;
	/**
		Duplicates all lines currently selected with any caret. Duplicates the entire line beneath the current one no matter where the caret is within the line.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("duplicate_lines")
	public function duplicate_lines():Void;
	/**
		Signal arguments: (line: int)
		
		Emitted when a breakpoint is added or removed from a line. If the line is removed via backspace, a signal is emitted at the old line.
	**/
	@:signal
	@:nativeName("breakpoint_toggled")
	@:signal_arg(0, "line", "int")
	public var breakpoint_toggled : godot.Signal;
	/**
		Emitted when the user requests code completion. This signal will not be sent if [method _request_code_completion] is overridden or [member code_completion_enabled] is [code]false[/code].
	**/
	@:signal
	@:nativeName("code_completion_requested")
	public var code_completion_requested : godot.Signal;
	/**
		Signal arguments: (symbol: String, line: int, column: int)
		
		Emitted when the user has clicked on a valid symbol.
	**/
	@:signal
	@:nativeName("symbol_lookup")
	@:signal_arg(0, "symbol", "String")
	@:signal_arg(1, "line", "int")
	@:signal_arg(2, "column", "int")
	public var symbol_lookup : godot.Signal;
	/**
		Signal arguments: (symbol: String)
		
		Emitted when the user hovers over a symbol. The symbol should be validated and responded to, by calling [method set_symbol_lookup_word_as_valid].
		[b]Note:[/b] [member symbol_lookup_on_click] must be [code]true[/code] for this signal to be emitted.
	**/
	@:signal
	@:nativeName("symbol_validate")
	@:signal_arg(0, "symbol", "String")
	public var symbol_validate : godot.Signal;
	/**
		Signal arguments: (symbol: String, line: int, column: int)
		
		Emitted when the user hovers over a symbol. Unlike [signal Control.mouse_entered], this signal is not emitted immediately, but when the cursor is over the symbol for [member ProjectSettings.gui/timers/tooltip_delay_sec] seconds.
		[b]Note:[/b] [member symbol_tooltip_on_hover] must be [code]true[/code] for this signal to be emitted.
	**/
	@:signal
	@:nativeName("symbol_hovered")
	@:signal_arg(0, "symbol", "String")
	@:signal_arg(1, "line", "int")
	@:signal_arg(2, "column", "int")
	public var symbol_hovered : godot.Signal;
}