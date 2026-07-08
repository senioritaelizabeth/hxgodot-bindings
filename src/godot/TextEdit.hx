/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	A multiline text editor. It also has limited facilities for editing code, such as syntax highlighting support. For more advanced facilities for editing code, see [CodeEdit].
	While entering text, it is possible to insert special characters using Unicode, OEM or Windows alt codes:
	- To enter Unicode codepoints, hold [kbd]Alt[/kbd] and type the codepoint on the numpad. For example, to enter the character [code]á[/code] (U+00E1), hold [kbd]Alt[/kbd] and type [kbd]+E1[/kbd] on the numpad (the leading zeroes can be omitted).
	- To enter OEM codepoints, hold [kbd]Alt[/kbd] and type the code on the numpad. For example, to enter the character [code]á[/code] (OEM 160), hold [kbd]Alt[/kbd] and type [code]160[/code] on the numpad.
	- To enter Windows codepoints, hold [kbd]Alt[/kbd] and type the code on the numpad. For example, to enter the character [code]á[/code] (Windows 0225), hold [kbd]Alt[/kbd] and type [kbd]0[/kbd], [kbd]2[/kbd], [kbd]2[/kbd], [kbd]5[/kbd] on the numpad. The leading zero here must [b]not[/b] be omitted, as this is how Windows codepoints are distinguished from OEM codepoints.
	[b]Note:[/b] Most viewport, caret, and edit methods contain a [code]caret_index[/code] argument for [member caret_multiple] support. The argument should be one of the following: [code]-1[/code] for all carets, [code]0[/code] for the main caret, or greater than [code]0[/code] for secondary carets in the order they were created.
	[b]Note:[/b] When holding down [kbd]Alt[/kbd], the vertical scroll wheel will scroll 5 times as fast as it would normally do. This also works in the Godot script editor.
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(false) @:is_instantiable(true) @:api_type("core") @:is_resource(false) @:is_node(true) extern class TextEdit extends godot.Control {
	public function new();
#if use_properties
	/**
		String value of the [TextEdit].
	**/
	@:index(null)
	@:getter("get_text")
	@:setter("set_text")
	@:reassignOnSubfieldEdit(set_text_impl)
	public var text(get, set) : String;
#else

	/**
		String value of the [TextEdit].
	**/
	@:index(null)
	@:getter("get_text")
	@:setter("set_text")
	public var text : String;
#end
#if use_properties
	/**
		Text shown when the [TextEdit] is empty. It is [b]not[/b] the [TextEdit]'s default value (see [member text]).
	**/
	@:index(null)
	@:getter("get_placeholder")
	@:setter("set_placeholder")
	@:reassignOnSubfieldEdit(set_placeholder_text_impl)
	public var placeholder_text(get, set) : String;
#else

	/**
		Text shown when the [TextEdit] is empty. It is [b]not[/b] the [TextEdit]'s default value (see [member text]).
	**/
	@:index(null)
	@:getter("get_placeholder")
	@:setter("set_placeholder")
	public var placeholder_text : String;
#end
#if use_properties
	/**
		If [code]false[/code], existing text cannot be modified and new text cannot be added.
	**/
	@:index(null)
	@:getter("is_editable")
	@:setter("set_editable")
	public var editable(get, set) : Bool;
#else

	/**
		If [code]false[/code], existing text cannot be modified and new text cannot be added.
	**/
	@:index(null)
	@:getter("is_editable")
	@:setter("set_editable")
	public var editable : Bool;
#end
#if use_properties
	/**
		If [code]true[/code], a right-click displays the context menu.
	**/
	@:index(null)
	@:getter("is_context_menu_enabled")
	@:setter("set_context_menu_enabled")
	public var context_menu_enabled(get, set) : Bool;
#else

	/**
		If [code]true[/code], a right-click displays the context menu.
	**/
	@:index(null)
	@:getter("is_context_menu_enabled")
	@:setter("set_context_menu_enabled")
	public var context_menu_enabled : Bool;
#end
#if use_properties
	/**
		If [code]true[/code], "Emoji and Symbols" menu is enabled.
	**/
	@:index(null)
	@:getter("is_emoji_menu_enabled")
	@:setter("set_emoji_menu_enabled")
	public var emoji_menu_enabled(get, set) : Bool;
#else

	/**
		If [code]true[/code], "Emoji and Symbols" menu is enabled.
	**/
	@:index(null)
	@:getter("is_emoji_menu_enabled")
	@:setter("set_emoji_menu_enabled")
	public var emoji_menu_enabled : Bool;
#end
#if use_properties
	/**
		If [code]true[/code] and [member caret_mid_grapheme] is [code]false[/code], backspace deletes an entire composite character such as ❤️‍🩹, instead of deleting part of the composite character.
	**/
	@:index(null)
	@:getter("is_backspace_deletes_composite_character_enabled")
	@:setter("set_backspace_deletes_composite_character_enabled")
	public var backspace_deletes_composite_character_enabled(get, set) : Bool;
#else

	/**
		If [code]true[/code] and [member caret_mid_grapheme] is [code]false[/code], backspace deletes an entire composite character such as ❤️‍🩹, instead of deleting part of the composite character.
	**/
	@:index(null)
	@:getter("is_backspace_deletes_composite_character_enabled")
	@:setter("set_backspace_deletes_composite_character_enabled")
	public var backspace_deletes_composite_character_enabled : Bool;
#end
#if use_properties
	/**
		If [code]true[/code], shortcut keys for context menu items are enabled, even if the context menu is disabled.
	**/
	@:index(null)
	@:getter("is_shortcut_keys_enabled")
	@:setter("set_shortcut_keys_enabled")
	public var shortcut_keys_enabled(get, set) : Bool;
#else

	/**
		If [code]true[/code], shortcut keys for context menu items are enabled, even if the context menu is disabled.
	**/
	@:index(null)
	@:getter("is_shortcut_keys_enabled")
	@:setter("set_shortcut_keys_enabled")
	public var shortcut_keys_enabled : Bool;
#end
#if use_properties
	/**
		If [code]true[/code], text can be selected.
		If [code]false[/code], text can not be selected by the user or by the [method select] or [method select_all] methods.
	**/
	@:index(null)
	@:getter("is_selecting_enabled")
	@:setter("set_selecting_enabled")
	public var selecting_enabled(get, set) : Bool;
#else

	/**
		If [code]true[/code], text can be selected.
		If [code]false[/code], text can not be selected by the user or by the [method select] or [method select_all] methods.
	**/
	@:index(null)
	@:getter("is_selecting_enabled")
	@:setter("set_selecting_enabled")
	public var selecting_enabled : Bool;
#end
#if use_properties
	/**
		If [code]true[/code], the selected text will be deselected when focus is lost.
	**/
	@:index(null)
	@:getter("is_deselect_on_focus_loss_enabled")
	@:setter("set_deselect_on_focus_loss_enabled")
	public var deselect_on_focus_loss_enabled(get, set) : Bool;
#else

	/**
		If [code]true[/code], the selected text will be deselected when focus is lost.
	**/
	@:index(null)
	@:getter("is_deselect_on_focus_loss_enabled")
	@:setter("set_deselect_on_focus_loss_enabled")
	public var deselect_on_focus_loss_enabled : Bool;
#end
#if use_properties
	/**
		If [code]true[/code], allow drag and drop of selected text. Text can still be dropped from other sources.
	**/
	@:index(null)
	@:getter("is_drag_and_drop_selection_enabled")
	@:setter("set_drag_and_drop_selection_enabled")
	public var drag_and_drop_selection_enabled(get, set) : Bool;
#else

	/**
		If [code]true[/code], allow drag and drop of selected text. Text can still be dropped from other sources.
	**/
	@:index(null)
	@:getter("is_drag_and_drop_selection_enabled")
	@:setter("set_drag_and_drop_selection_enabled")
	public var drag_and_drop_selection_enabled : Bool;
#end
#if use_properties
	/**
		If [code]false[/code], using middle mouse button to paste clipboard will be disabled.
		[b]Note:[/b] This method is only implemented on Linux.
	**/
	@:index(null)
	@:getter("is_middle_mouse_paste_enabled")
	@:setter("set_middle_mouse_paste_enabled")
	public var middle_mouse_paste_enabled(get, set) : Bool;
#else

	/**
		If [code]false[/code], using middle mouse button to paste clipboard will be disabled.
		[b]Note:[/b] This method is only implemented on Linux.
	**/
	@:index(null)
	@:getter("is_middle_mouse_paste_enabled")
	@:setter("set_middle_mouse_paste_enabled")
	public var middle_mouse_paste_enabled : Bool;
#end
#if use_properties
	/**
		If [code]true[/code], copying or cutting without a selection is performed on all lines with a caret. Otherwise, copy and cut require a selection.
	**/
	@:index(null)
	@:getter("is_empty_selection_clipboard_enabled")
	@:setter("set_empty_selection_clipboard_enabled")
	public var empty_selection_clipboard_enabled(get, set) : Bool;
#else

	/**
		If [code]true[/code], copying or cutting without a selection is performed on all lines with a caret. Otherwise, copy and cut require a selection.
	**/
	@:index(null)
	@:getter("is_empty_selection_clipboard_enabled")
	@:setter("set_empty_selection_clipboard_enabled")
	public var empty_selection_clipboard_enabled : Bool;
#end
#if !use_properties
	/**
		Sets the line wrapping mode to use.
	**/
	@:index(null)
	@:getter("get_line_wrapping_mode")
	@:setter("set_line_wrapping_mode")
	public var wrap_mode : Int;
#end
#if !use_properties
	/**
		If [member wrap_mode] is set to [constant LINE_WRAPPING_BOUNDARY], sets text wrapping mode.
	**/
	@:index(null)
	@:getter("get_autowrap_mode")
	@:setter("set_autowrap_mode")
	public var autowrap_mode : Int;
#end
#if use_properties
	/**
		If [code]true[/code], all wrapped lines are indented to the same amount as the unwrapped line.
	**/
	@:index(null)
	@:getter("is_indent_wrapped_lines")
	@:setter("set_indent_wrapped_lines")
	public var indent_wrapped_lines(get, set) : Bool;
#else

	/**
		If [code]true[/code], all wrapped lines are indented to the same amount as the unwrapped line.
	**/
	@:index(null)
	@:getter("is_indent_wrapped_lines")
	@:setter("set_indent_wrapped_lines")
	public var indent_wrapped_lines : Bool;
#end
#if use_properties
	/**
		If [code]true[/code], [member ProjectSettings.input/ui_text_indent] input [code]Tab[/code] character, otherwise it moves keyboard focus to the next [Control] in the scene.
	**/
	@:index(null)
	@:getter("get_tab_input_mode")
	@:setter("set_tab_input_mode")
	public var tab_input_mode(get, set) : Bool;
#else

	/**
		If [code]true[/code], [member ProjectSettings.input/ui_text_indent] input [code]Tab[/code] character, otherwise it moves keyboard focus to the next [Control] in the scene.
	**/
	@:index(null)
	@:getter("get_tab_input_mode")
	@:setter("set_tab_input_mode")
	public var tab_input_mode : Bool;
#end
#if use_properties
	/**
		If [code]true[/code], the native virtual keyboard is enabled on platforms that support it.
	**/
	@:index(null)
	@:getter("is_virtual_keyboard_enabled")
	@:setter("set_virtual_keyboard_enabled")
	public var virtual_keyboard_enabled(get, set) : Bool;
#else

	/**
		If [code]true[/code], the native virtual keyboard is enabled on platforms that support it.
	**/
	@:index(null)
	@:getter("is_virtual_keyboard_enabled")
	@:setter("set_virtual_keyboard_enabled")
	public var virtual_keyboard_enabled : Bool;
#end
#if use_properties
	/**
		If [code]true[/code], the native virtual keyboard is shown on focus events on platforms that support it.
	**/
	@:index(null)
	@:getter("get_virtual_keyboard_show_on_focus")
	@:setter("set_virtual_keyboard_show_on_focus")
	public var virtual_keyboard_show_on_focus(get, set) : Bool;
#else

	/**
		If [code]true[/code], the native virtual keyboard is shown on focus events on platforms that support it.
	**/
	@:index(null)
	@:getter("get_virtual_keyboard_show_on_focus")
	@:setter("set_virtual_keyboard_show_on_focus")
	public var virtual_keyboard_show_on_focus : Bool;
#end
#if use_properties
	/**
		Scroll smoothly over the text rather than jumping to the next location.
	**/
	@:index(null)
	@:getter("is_smooth_scroll_enabled")
	@:setter("set_smooth_scroll_enabled")
	public var scroll_smooth(get, set) : Bool;
#else

	/**
		Scroll smoothly over the text rather than jumping to the next location.
	**/
	@:index(null)
	@:getter("is_smooth_scroll_enabled")
	@:setter("set_smooth_scroll_enabled")
	public var scroll_smooth : Bool;
#end
#if use_properties
	/**
		Sets the scroll speed with the minimap or when [member scroll_smooth] is enabled.
	**/
	@:index(null)
	@:getter("get_v_scroll_speed")
	@:setter("set_v_scroll_speed")
	public var scroll_v_scroll_speed(get, set) : Float;
#else

	/**
		Sets the scroll speed with the minimap or when [member scroll_smooth] is enabled.
	**/
	@:index(null)
	@:getter("get_v_scroll_speed")
	@:setter("set_v_scroll_speed")
	public var scroll_v_scroll_speed : Float;
#end
#if use_properties
	/**
		Allow scrolling past the last line into "virtual" space.
	**/
	@:index(null)
	@:getter("is_scroll_past_end_of_file_enabled")
	@:setter("set_scroll_past_end_of_file_enabled")
	public var scroll_past_end_of_file(get, set) : Bool;
#else

	/**
		Allow scrolling past the last line into "virtual" space.
	**/
	@:index(null)
	@:getter("is_scroll_past_end_of_file_enabled")
	@:setter("set_scroll_past_end_of_file_enabled")
	public var scroll_past_end_of_file : Bool;
#end
#if use_properties
	/**
		If there is a vertical scrollbar, this determines the current vertical scroll value in line numbers, starting at 0 for the top line.
	**/
	@:index(null)
	@:getter("get_v_scroll")
	@:setter("set_v_scroll")
	public var scroll_vertical(get, set) : Float;
#else

	/**
		If there is a vertical scrollbar, this determines the current vertical scroll value in line numbers, starting at 0 for the top line.
	**/
	@:index(null)
	@:getter("get_v_scroll")
	@:setter("set_v_scroll")
	public var scroll_vertical : Float;
#end
#if use_properties
	/**
		If there is a horizontal scrollbar, this determines the current horizontal scroll value in pixels.
	**/
	@:index(null)
	@:getter("get_h_scroll")
	@:setter("set_h_scroll")
	public var scroll_horizontal(get, set) : Int;
#else

	/**
		If there is a horizontal scrollbar, this determines the current horizontal scroll value in pixels.
	**/
	@:index(null)
	@:getter("get_h_scroll")
	@:setter("set_h_scroll")
	public var scroll_horizontal : Int;
#end
#if use_properties
	/**
		If [code]true[/code], [TextEdit] fits its minimum height to the number of visible lines instead of scrolling vertically. If a maximum height is set (for example via [member Control.custom_maximum_size]) and content exceeds it, a vertical scrollbar is shown.
	**/
	@:index(null)
	@:getter("is_fit_content_height_enabled")
	@:setter("set_fit_content_height_enabled")
	public var scroll_fit_content_height(get, set) : Bool;
#else

	/**
		If [code]true[/code], [TextEdit] fits its minimum height to the number of visible lines instead of scrolling vertically. If a maximum height is set (for example via [member Control.custom_maximum_size]) and content exceeds it, a vertical scrollbar is shown.
	**/
	@:index(null)
	@:getter("is_fit_content_height_enabled")
	@:setter("set_fit_content_height_enabled")
	public var scroll_fit_content_height : Bool;
#end
#if use_properties
	/**
		If [code]true[/code], [TextEdit] fits its minimum width to the widest line instead of scrolling horizontally. If a maximum width is set (for example via [member Control.custom_maximum_size]) and content exceeds it, a horizontal scrollbar is shown.
	**/
	@:index(null)
	@:getter("is_fit_content_width_enabled")
	@:setter("set_fit_content_width_enabled")
	public var scroll_fit_content_width(get, set) : Bool;
#else

	/**
		If [code]true[/code], [TextEdit] fits its minimum width to the widest line instead of scrolling horizontally. If a maximum width is set (for example via [member Control.custom_maximum_size]) and content exceeds it, a horizontal scrollbar is shown.
	**/
	@:index(null)
	@:getter("is_fit_content_width_enabled")
	@:setter("set_fit_content_width_enabled")
	public var scroll_fit_content_width : Bool;
#end
#if use_properties
	/**
		If [code]true[/code], a minimap is shown, providing an outline of your source code. The minimap uses a fixed-width text size.
	**/
	@:index(null)
	@:getter("is_drawing_minimap")
	@:setter("set_draw_minimap")
	public var minimap_draw(get, set) : Bool;
#else

	/**
		If [code]true[/code], a minimap is shown, providing an outline of your source code. The minimap uses a fixed-width text size.
	**/
	@:index(null)
	@:getter("is_drawing_minimap")
	@:setter("set_draw_minimap")
	public var minimap_draw : Bool;
#end
#if use_properties
	/**
		The width, in pixels, of the minimap.
	**/
	@:index(null)
	@:getter("get_minimap_width")
	@:setter("set_minimap_width")
	public var minimap_width(get, set) : Int;
#else

	/**
		The width, in pixels, of the minimap.
	**/
	@:index(null)
	@:getter("get_minimap_width")
	@:setter("set_minimap_width")
	public var minimap_width : Int;
#end
#if !use_properties
	/**
		Set the type of caret to draw.
	**/
	@:index(null)
	@:getter("get_caret_type")
	@:setter("set_caret_type")
	public var caret_type : Int;
#end
#if use_properties
	/**
		If [code]true[/code], makes the caret blink.
	**/
	@:index(null)
	@:getter("is_caret_blink_enabled")
	@:setter("set_caret_blink_enabled")
	public var caret_blink(get, set) : Bool;
#else

	/**
		If [code]true[/code], makes the caret blink.
	**/
	@:index(null)
	@:getter("is_caret_blink_enabled")
	@:setter("set_caret_blink_enabled")
	public var caret_blink : Bool;
#end
#if use_properties
	/**
		The interval at which the caret blinks (in seconds).
	**/
	@:index(null)
	@:getter("get_caret_blink_interval")
	@:setter("set_caret_blink_interval")
	public var caret_blink_interval(get, set) : Float;
#else

	/**
		The interval at which the caret blinks (in seconds).
	**/
	@:index(null)
	@:getter("get_caret_blink_interval")
	@:setter("set_caret_blink_interval")
	public var caret_blink_interval : Float;
#end
#if use_properties
	/**
		If [code]true[/code], caret will be visible when [member editable] is disabled.
	**/
	@:index(null)
	@:getter("is_drawing_caret_when_editable_disabled")
	@:setter("set_draw_caret_when_editable_disabled")
	public var caret_draw_when_editable_disabled(get, set) : Bool;
#else

	/**
		If [code]true[/code], caret will be visible when [member editable] is disabled.
	**/
	@:index(null)
	@:getter("is_drawing_caret_when_editable_disabled")
	@:setter("set_draw_caret_when_editable_disabled")
	public var caret_draw_when_editable_disabled : Bool;
#end
#if use_properties
	/**
		If [code]true[/code], a right-click moves the caret at the mouse position before displaying the context menu.
		If [code]false[/code], the context menu ignores mouse location.
	**/
	@:index(null)
	@:getter("is_move_caret_on_right_click_enabled")
	@:setter("set_move_caret_on_right_click_enabled")
	public var caret_move_on_right_click(get, set) : Bool;
#else

	/**
		If [code]true[/code], a right-click moves the caret at the mouse position before displaying the context menu.
		If [code]false[/code], the context menu ignores mouse location.
	**/
	@:index(null)
	@:getter("is_move_caret_on_right_click_enabled")
	@:setter("set_move_caret_on_right_click_enabled")
	public var caret_move_on_right_click : Bool;
#end
#if use_properties
	/**
		Allow moving caret, selecting and removing the individual composite character components.
		[b]Note:[/b] [kbd]Backspace[/kbd] is always removing individual composite character components.
	**/
	@:index(null)
	@:getter("is_caret_mid_grapheme_enabled")
	@:setter("set_caret_mid_grapheme_enabled")
	public var caret_mid_grapheme(get, set) : Bool;
#else

	/**
		Allow moving caret, selecting and removing the individual composite character components.
		[b]Note:[/b] [kbd]Backspace[/kbd] is always removing individual composite character components.
	**/
	@:index(null)
	@:getter("is_caret_mid_grapheme_enabled")
	@:setter("set_caret_mid_grapheme_enabled")
	public var caret_mid_grapheme : Bool;
#end
#if use_properties
	/**
		If [code]true[/code], multiple carets are allowed. Left-clicking with [kbd]Alt[/kbd] adds a new caret. See [method add_caret] and [method get_caret_count].
	**/
	@:index(null)
	@:getter("is_multiple_carets_enabled")
	@:setter("set_multiple_carets_enabled")
	public var caret_multiple(get, set) : Bool;
#else

	/**
		If [code]true[/code], multiple carets are allowed. Left-clicking with [kbd]Alt[/kbd] adds a new caret. See [method add_caret] and [method get_caret_count].
	**/
	@:index(null)
	@:getter("is_multiple_carets_enabled")
	@:setter("set_multiple_carets_enabled")
	public var caret_multiple : Bool;
#end
#if use_properties
	/**
		If [code]false[/code], using [kbd]Ctrl + Left[/kbd] or [kbd]Ctrl + Right[/kbd] ([kbd]Cmd + Left[/kbd] or [kbd]Cmd + Right[/kbd] on macOS) bindings will stop moving caret only if a space or punctuation is detected. If [code]true[/code], it will also stop the caret if a character is part of [code]!"#$%&'()*+,-./:;<=>?@[\]^`{|}~[/code], the Unicode General Punctuation table, or the Unicode CJK Punctuation table. Useful for subword moving. This behavior also will be applied to the behavior of text selection.
	**/
	@:index(null)
	@:getter("is_default_word_separators_enabled")
	@:setter("set_use_default_word_separators")
	public var use_default_word_separators(get, set) : Bool;
#else

	/**
		If [code]false[/code], using [kbd]Ctrl + Left[/kbd] or [kbd]Ctrl + Right[/kbd] ([kbd]Cmd + Left[/kbd] or [kbd]Cmd + Right[/kbd] on macOS) bindings will stop moving caret only if a space or punctuation is detected. If [code]true[/code], it will also stop the caret if a character is part of [code]!"#$%&'()*+,-./:;<=>?@[\]^`{|}~[/code], the Unicode General Punctuation table, or the Unicode CJK Punctuation table. Useful for subword moving. This behavior also will be applied to the behavior of text selection.
	**/
	@:index(null)
	@:getter("is_default_word_separators_enabled")
	@:setter("set_use_default_word_separators")
	public var use_default_word_separators : Bool;
#end
#if use_properties
	/**
		If [code]false[/code], using [kbd]Ctrl + Left[/kbd] or [kbd]Ctrl + Right[/kbd] ([kbd]Cmd + Left[/kbd] or [kbd]Cmd + Right[/kbd] on macOS) bindings will use the behavior of [member use_default_word_separators]. If [code]true[/code], it will also stop the caret if a character within [member custom_word_separators] is detected. Useful for subword moving. This behavior also will be applied to the behavior of text selection.
	**/
	@:index(null)
	@:getter("is_custom_word_separators_enabled")
	@:setter("set_use_custom_word_separators")
	public var use_custom_word_separators(get, set) : Bool;
#else

	/**
		If [code]false[/code], using [kbd]Ctrl + Left[/kbd] or [kbd]Ctrl + Right[/kbd] ([kbd]Cmd + Left[/kbd] or [kbd]Cmd + Right[/kbd] on macOS) bindings will use the behavior of [member use_default_word_separators]. If [code]true[/code], it will also stop the caret if a character within [member custom_word_separators] is detected. Useful for subword moving. This behavior also will be applied to the behavior of text selection.
	**/
	@:index(null)
	@:getter("is_custom_word_separators_enabled")
	@:setter("set_use_custom_word_separators")
	public var use_custom_word_separators : Bool;
#end
#if use_properties
	/**
		The characters to consider as word delimiters if [member use_custom_word_separators] is [code]true[/code]. The characters should be defined without separation, for example [code]#_![/code].
	**/
	@:index(null)
	@:getter("get_custom_word_separators")
	@:setter("set_custom_word_separators")
	@:reassignOnSubfieldEdit(set_custom_word_separators_impl)
	public var custom_word_separators(get, set) : String;
#else

	/**
		The characters to consider as word delimiters if [member use_custom_word_separators] is [code]true[/code]. The characters should be defined without separation, for example [code]#_![/code].
	**/
	@:index(null)
	@:getter("get_custom_word_separators")
	@:setter("set_custom_word_separators")
	public var custom_word_separators : String;
#end
#if use_properties
	/**
		The syntax highlighter to use.
		[b]Note:[/b] A [SyntaxHighlighter] instance should not be used across multiple [TextEdit] nodes.
	**/
	@:index(null)
	@:getter("get_syntax_highlighter")
	@:setter("set_syntax_highlighter")
	public var syntax_highlighter(get, set) : godot.SyntaxHighlighter;
#else

	/**
		The syntax highlighter to use.
		[b]Note:[/b] A [SyntaxHighlighter] instance should not be used across multiple [TextEdit] nodes.
	**/
	@:index(null)
	@:getter("get_syntax_highlighter")
	@:setter("set_syntax_highlighter")
	public var syntax_highlighter : godot.SyntaxHighlighter;
#end
#if use_properties
	/**
		If [code]true[/code], all occurrences of the selected text will be highlighted.
	**/
	@:index(null)
	@:getter("is_highlight_all_occurrences_enabled")
	@:setter("set_highlight_all_occurrences")
	public var highlight_all_occurrences(get, set) : Bool;
#else

	/**
		If [code]true[/code], all occurrences of the selected text will be highlighted.
	**/
	@:index(null)
	@:getter("is_highlight_all_occurrences_enabled")
	@:setter("set_highlight_all_occurrences")
	public var highlight_all_occurrences : Bool;
#end
#if use_properties
	/**
		If [code]true[/code], the line containing the cursor is highlighted.
	**/
	@:index(null)
	@:getter("is_highlight_current_line_enabled")
	@:setter("set_highlight_current_line")
	public var highlight_current_line(get, set) : Bool;
#else

	/**
		If [code]true[/code], the line containing the cursor is highlighted.
	**/
	@:index(null)
	@:getter("is_highlight_current_line_enabled")
	@:setter("set_highlight_current_line")
	public var highlight_current_line : Bool;
#end
#if use_properties
	/**
		If [code]true[/code], control characters are displayed.
	**/
	@:index(null)
	@:getter("get_draw_control_chars")
	@:setter("set_draw_control_chars")
	public var draw_control_chars(get, set) : Bool;
#else

	/**
		If [code]true[/code], control characters are displayed.
	**/
	@:index(null)
	@:getter("get_draw_control_chars")
	@:setter("set_draw_control_chars")
	public var draw_control_chars : Bool;
#end
#if use_properties
	/**
		If [code]true[/code], the "tab" character will have a visible representation.
	**/
	@:index(null)
	@:getter("is_drawing_tabs")
	@:setter("set_draw_tabs")
	public var draw_tabs(get, set) : Bool;
#else

	/**
		If [code]true[/code], the "tab" character will have a visible representation.
	**/
	@:index(null)
	@:getter("is_drawing_tabs")
	@:setter("set_draw_tabs")
	public var draw_tabs : Bool;
#end
#if use_properties
	/**
		If [code]true[/code], the "space" character will have a visible representation.
	**/
	@:index(null)
	@:getter("is_drawing_spaces")
	@:setter("set_draw_spaces")
	public var draw_spaces(get, set) : Bool;
#else

	/**
		If [code]true[/code], the "space" character will have a visible representation.
	**/
	@:index(null)
	@:getter("is_drawing_spaces")
	@:setter("set_draw_spaces")
	public var draw_spaces : Bool;
#end
#if !use_properties
	/**
		Base text writing direction.
	**/
	@:index(null)
	@:getter("get_text_direction")
	@:setter("set_text_direction")
	public var text_direction : Int;
#end
#if use_properties
	/**
		Language code used for line-breaking and text shaping algorithms. If left empty, the current locale is used instead.
	**/
	@:index(null)
	@:getter("get_language")
	@:setter("set_language")
	@:reassignOnSubfieldEdit(set_language_impl)
	public var language(get, set) : String;
#else

	/**
		Language code used for line-breaking and text shaping algorithms. If left empty, the current locale is used instead.
	**/
	@:index(null)
	@:getter("get_language")
	@:setter("set_language")
	public var language : String;
#end
#if !use_properties
	/**
		Set BiDi algorithm override for the structured text.
	**/
	@:index(null)
	@:getter("get_structured_text_bidi_override")
	@:setter("set_structured_text_bidi_override")
	public var structured_text_bidi_override : Int;
#end
#if use_properties
	/**
		Set additional options for BiDi override.
	**/
	@:index(null)
	@:getter("get_structured_text_bidi_override_options")
	@:setter("set_structured_text_bidi_override_options")
	@:reassignOnSubfieldEdit(set_structured_text_bidi_override_options_impl)
	public var structured_text_bidi_override_options(get, set) : GodotArray;
#else

	/**
		Set additional options for BiDi override.
	**/
	@:index(null)
	@:getter("get_structured_text_bidi_override_options")
	@:setter("set_structured_text_bidi_override_options")
	public var structured_text_bidi_override_options : GodotArray;
#end
	/**
		Override this method to define what happens when the user types in the provided key [param unicode_char].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(3937882851.)
	@:hash_compatibility(null)
	@:nativeName("_handle_unicode_input")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	public function _handle_unicode_input(@:meta("int32") unicode_char:Int, @:meta("int32") caret_index:Int):Void;
	/**
		Override this method to define what happens when the user presses the backspace key.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("_backspace")
	@:argMeta(0, ":meta"("int32"))
	public function _backspace(@:meta("int32") caret_index:Int):Void;
	/**
		Override this method to define what happens when the user performs a cut operation.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("_cut")
	@:argMeta(0, ":meta"("int32"))
	public function _cut(@:meta("int32") caret_index:Int):Void;
	/**
		Override this method to define what happens when the user performs a copy operation.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("_copy")
	@:argMeta(0, ":meta"("int32"))
	public function _copy(@:meta("int32") caret_index:Int):Void;
	/**
		Override this method to define what happens when the user performs a paste operation.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("_paste")
	@:argMeta(0, ":meta"("int32"))
	public function _paste(@:meta("int32") caret_index:Int):Void;
	/**
		Override this method to define what happens when the user performs a paste operation with middle mouse button.
		[b]Note:[/b] This method is only implemented on Linux.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("_paste_primary_clipboard")
	@:argMeta(0, ":meta"("int32"))
	public function _paste_primary_clipboard(@:meta("int32") caret_index:Int):Void;
	/**
		Returns [code]true[/code] if the user has text in the [url=https://en.wikipedia.org/wiki/Input_method]Input Method Editor[/url] (IME).
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("has_ime_text")
	public function has_ime_text():Bool;
	/**
		Closes the [url=https://en.wikipedia.org/wiki/Input_method]Input Method Editor[/url] (IME) if it is open. Any text in the IME will be lost.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("cancel_ime")
	public function cancel_ime():Void;
	/**
		Applies text from the [url=https://en.wikipedia.org/wiki/Input_method]Input Method Editor[/url] (IME) to each caret and closes the IME if it is open.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("apply_ime")
	public function apply_ime():Void;
#if use_properties
	public extern inline function set_editable(v: Bool): Bool {
		set_editable_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_editable")
	@:native("set_editable")
	public function set_editable_impl(enabled:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_editable")
	public function set_editable(enabled:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_editable")
	@:native("is_editable")
	public function get_editable():Bool;
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(119160795)
	@:hash_compatibility(null)
	@:nativeName("set_text_direction")
	public function set_text_direction(direction:godot.Control_TextDirection):Void;
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(797257663)
	@:hash_compatibility(null)
	@:nativeName("get_text_direction")
	public function get_text_direction():godot.Control_TextDirection;
#if use_properties
	public extern inline function set_language(v: String): String {
		set_language_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(83702148)
	@:hash_compatibility(null)
	@:nativeName("set_language")
	@:native("set_language")
	public function set_language_impl(language:String):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(83702148)
	@:hash_compatibility(null)
	@:nativeName("set_language")
	public function set_language(language:String):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(201670096)
	@:hash_compatibility(null)
	@:nativeName("get_language")
	public function get_language():String;
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(55961453)
	@:hash_compatibility(null)
	@:nativeName("set_structured_text_bidi_override")
	public function set_structured_text_bidi_override(parser:godot.TextServer_StructuredTextParser):Void;
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3385126229.)
	@:hash_compatibility(null)
	@:nativeName("get_structured_text_bidi_override")
	public function get_structured_text_bidi_override():godot.TextServer_StructuredTextParser;
#if use_properties
	public extern inline function set_structured_text_bidi_override_options(v: GodotArray): GodotArray {
		set_structured_text_bidi_override_options_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(381264803)
	@:hash_compatibility(null)
	@:nativeName("set_structured_text_bidi_override_options")
	@:native("set_structured_text_bidi_override_options")
	public function set_structured_text_bidi_override_options_impl(args:GodotArray):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(381264803)
	@:hash_compatibility(null)
	@:nativeName("set_structured_text_bidi_override_options")
	public function set_structured_text_bidi_override_options(args:GodotArray):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3995934104.)
	@:hash_compatibility(null)
	@:nativeName("get_structured_text_bidi_override_options")
	public function get_structured_text_bidi_override_options():GodotArray;
	/**
		Sets the tab size for the [TextEdit] to use.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_tab_size")
	@:argMeta(0, ":meta"("int32"))
	public function set_tab_size(@:meta("int32") size:Int):Void;
	/**
		Returns the [TextEdit]'s' tab size.
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_tab_size")
	public function get_tab_size():Int;
#if use_properties
	public extern inline function set_indent_wrapped_lines(v: Bool): Bool {
		set_indent_wrapped_lines_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_indent_wrapped_lines")
	@:native("set_indent_wrapped_lines")
	public function set_indent_wrapped_lines_impl(enabled:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_indent_wrapped_lines")
	public function set_indent_wrapped_lines(enabled:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_indent_wrapped_lines")
	@:native("is_indent_wrapped_lines")
	public function get_indent_wrapped_lines():Bool;
#if use_properties
	public extern inline function set_tab_input_mode(v: Bool): Bool {
		set_tab_input_mode_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_tab_input_mode")
	@:native("set_tab_input_mode")
	public function set_tab_input_mode_impl(enabled:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_tab_input_mode")
	public function set_tab_input_mode(enabled:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("get_tab_input_mode")
	public function get_tab_input_mode():Bool;
	/**
		If [code]true[/code], enables overtype mode. In this mode, typing overrides existing text instead of inserting text. The [member ProjectSettings.input/ui_text_toggle_insert_mode] action toggles overtype mode. See [method is_overtype_mode_enabled].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_overtype_mode_enabled")
	public function set_overtype_mode_enabled(enabled:Bool):Void;
	/**
		Returns [code]true[/code] if overtype mode is enabled. See [method set_overtype_mode_enabled].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_overtype_mode_enabled")
	public function is_overtype_mode_enabled():Bool;
#if use_properties
	public extern inline function set_context_menu_enabled(v: Bool): Bool {
		set_context_menu_enabled_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_context_menu_enabled")
	@:native("set_context_menu_enabled")
	public function set_context_menu_enabled_impl(enabled:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_context_menu_enabled")
	public function set_context_menu_enabled(enabled:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_context_menu_enabled")
	@:native("is_context_menu_enabled")
	public function get_context_menu_enabled():Bool;
#if use_properties
	public extern inline function set_emoji_menu_enabled(v: Bool): Bool {
		set_emoji_menu_enabled_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_emoji_menu_enabled")
	@:native("set_emoji_menu_enabled")
	public function set_emoji_menu_enabled_impl(enable:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_emoji_menu_enabled")
	public function set_emoji_menu_enabled(enable:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_emoji_menu_enabled")
	@:native("is_emoji_menu_enabled")
	public function get_emoji_menu_enabled():Bool;
#if use_properties
	public extern inline function set_backspace_deletes_composite_character_enabled(v: Bool): Bool {
		set_backspace_deletes_composite_character_enabled_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_backspace_deletes_composite_character_enabled")
	@:native("set_backspace_deletes_composite_character_enabled")
	public function set_backspace_deletes_composite_character_enabled_impl(enable:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_backspace_deletes_composite_character_enabled")
	public function set_backspace_deletes_composite_character_enabled(enable:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_backspace_deletes_composite_character_enabled")
	@:native("is_backspace_deletes_composite_character_enabled")
	public function get_backspace_deletes_composite_character_enabled():Bool;
#if use_properties
	public extern inline function set_shortcut_keys_enabled(v: Bool): Bool {
		set_shortcut_keys_enabled_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_shortcut_keys_enabled")
	@:native("set_shortcut_keys_enabled")
	public function set_shortcut_keys_enabled_impl(enabled:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_shortcut_keys_enabled")
	public function set_shortcut_keys_enabled(enabled:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_shortcut_keys_enabled")
	@:native("is_shortcut_keys_enabled")
	public function get_shortcut_keys_enabled():Bool;
#if use_properties
	public extern inline function set_virtual_keyboard_enabled(v: Bool): Bool {
		set_virtual_keyboard_enabled_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_virtual_keyboard_enabled")
	@:native("set_virtual_keyboard_enabled")
	public function set_virtual_keyboard_enabled_impl(enabled:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_virtual_keyboard_enabled")
	public function set_virtual_keyboard_enabled(enabled:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_virtual_keyboard_enabled")
	@:native("is_virtual_keyboard_enabled")
	public function get_virtual_keyboard_enabled():Bool;
#if use_properties
	public extern inline function set_virtual_keyboard_show_on_focus(v: Bool): Bool {
		set_virtual_keyboard_show_on_focus_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_virtual_keyboard_show_on_focus")
	@:native("set_virtual_keyboard_show_on_focus")
	public function set_virtual_keyboard_show_on_focus_impl(show_on_focus:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_virtual_keyboard_show_on_focus")
	public function set_virtual_keyboard_show_on_focus(show_on_focus:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("get_virtual_keyboard_show_on_focus")
	public function get_virtual_keyboard_show_on_focus():Bool;
#if use_properties
	public extern inline function set_middle_mouse_paste_enabled(v: Bool): Bool {
		set_middle_mouse_paste_enabled_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_middle_mouse_paste_enabled")
	@:native("set_middle_mouse_paste_enabled")
	public function set_middle_mouse_paste_enabled_impl(enabled:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_middle_mouse_paste_enabled")
	public function set_middle_mouse_paste_enabled(enabled:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_middle_mouse_paste_enabled")
	@:native("is_middle_mouse_paste_enabled")
	public function get_middle_mouse_paste_enabled():Bool;
#if use_properties
	public extern inline function set_empty_selection_clipboard_enabled(v: Bool): Bool {
		set_empty_selection_clipboard_enabled_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_empty_selection_clipboard_enabled")
	@:native("set_empty_selection_clipboard_enabled")
	public function set_empty_selection_clipboard_enabled_impl(enabled:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_empty_selection_clipboard_enabled")
	public function set_empty_selection_clipboard_enabled(enabled:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_empty_selection_clipboard_enabled")
	@:native("is_empty_selection_clipboard_enabled")
	public function get_empty_selection_clipboard_enabled():Bool;
	/**
		Performs a full reset of [TextEdit], including undo history.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("clear")
	public function clear():Void;
#if use_properties
	public extern inline function set_text(v: String): String {
		set_text_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(83702148)
	@:hash_compatibility(null)
	@:nativeName("set_text")
	@:native("set_text")
	public function set_text_impl(text:String):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(83702148)
	@:hash_compatibility(null)
	@:nativeName("set_text")
	public function set_text(text:String):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(201670096)
	@:hash_compatibility(null)
	@:nativeName("get_text")
	public function get_text():String;
	/**
		Returns the number of lines in the text.
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_line_count")
	public function get_line_count():Int;
#if use_properties
	public extern inline function set_placeholder_text(v: String): String {
		set_placeholder_text_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(83702148)
	@:hash_compatibility(null)
	@:nativeName("set_placeholder")
	@:native("set_placeholder_text")
	public function set_placeholder_text_impl(text:String):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(83702148)
	@:hash_compatibility(null)
	@:nativeName("set_placeholder")
	@:native("set_placeholder")
	public function set_placeholder_text(text:String):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(201670096)
	@:hash_compatibility(null)
	@:nativeName("get_placeholder")
	@:native("get_placeholder")
	public function get_placeholder_text():String;
	/**
		Sets the text for a specific [param line].
		Carets on the line will attempt to keep their visual x position.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(501894301)
	@:hash_compatibility(null)
	@:nativeName("set_line")
	@:argMeta(0, ":meta"("int32"))
	public function set_line(@:meta("int32") line:Int, new_text:String):Void;
	/**
		Returns the text of a specific line.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(844755477)
	@:hash_compatibility(null)
	@:nativeName("get_line")
	@:argMeta(0, ":meta"("int32"))
	public function get_line(@:meta("int32") line:Int):String;
	/**
		Returns line text as it is currently displayed, including IME composition string.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(844755477)
	@:hash_compatibility(null)
	@:nativeName("get_line_with_ime")
	@:argMeta(0, ":meta"("int32"))
	public function get_line_with_ime(@:meta("int32") line:Int):String;
	/**
		Returns the width in pixels of the [param wrap_index] on [param line].
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(688195400)
	@:hash_compatibility([3294126239.])
	@:nativeName("get_line_width")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	@:argMeta(1, ":default_value"("-1"))
	#if gdscript @:argMeta(1, ":noNullPad"("-1")) #end
	public function get_line_width(@:meta("int32") line:Int, @:meta("int32") @:default_value("-1") #if gdscript @:noNullPad("-1") #end wrap_index:Int = -1):Int;
	/**
		Returns the maximum value of the line height among all lines.
		[b]Note:[/b] The return value is influenced by [theme_item line_spacing] and [theme_item font_size]. And it will not be less than [code]1[/code].
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_line_height")
	public function get_line_height():Int;
	/**
		Returns the indent level of the given line. This is the number of spaces and tabs at the beginning of the line, with the tabs taking the tab size into account (see [method get_tab_size]).
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(923996154)
	@:hash_compatibility(null)
	@:nativeName("get_indent_level")
	@:argMeta(0, ":meta"("int32"))
	public function get_indent_level(@:meta("int32") line:Int):Int;
	/**
		Returns the first column containing a non-whitespace character on the given line. If there is only whitespace, returns the number of characters.
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(923996154)
	@:hash_compatibility(null)
	@:nativeName("get_first_non_whitespace_column")
	@:argMeta(0, ":meta"("int32"))
	public function get_first_non_whitespace_column(@:meta("int32") line:Int):Int;
	/**
		Swaps the two lines. Carets will be swapped with the lines.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3937882851.)
	@:hash_compatibility(null)
	@:nativeName("swap_lines")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	public function swap_lines(@:meta("int32") from_line:Int, @:meta("int32") to_line:Int):Void;
	/**
		Inserts a new line with [param text] at [param line].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(501894301)
	@:hash_compatibility(null)
	@:nativeName("insert_line_at")
	@:argMeta(0, ":meta"("int32"))
	public function insert_line_at(@:meta("int32") line:Int, text:String):Void;
	/**
		Removes the line of text at [param line]. Carets on this line will attempt to match their previous visual x position.
		If [param move_carets_down] is [code]true[/code] carets will move to the next line down, otherwise carets will move up.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(972357352)
	@:hash_compatibility(null)
	@:nativeName("remove_line_at")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":default_value"("true"))
	#if gdscript @:argMeta(1, ":noNullPad"("true")) #end
	public function remove_line_at(@:meta("int32") line:Int, @:default_value("true") #if gdscript @:noNullPad("true") #end move_carets_down:Bool = true):Void;
	/**
		Insert the specified text at the caret position.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2697778442.)
	@:hash_compatibility([3043792800.])
	@:nativeName("insert_text_at_caret")
	@:argMeta(1, ":meta"("int32"))
	@:argMeta(1, ":default_value"("-1"))
	#if gdscript @:argMeta(1, ":noNullPad"("-1")) #end
	public function insert_text_at_caret(text:String, @:meta("int32") @:default_value("-1") #if gdscript @:noNullPad("-1") #end caret_index:Int = -1):Void;
	/**
		Inserts the [param text] at [param line] and [param column].
		If [param before_selection_begin] is [code]true[/code], carets and selections that begin at [param line] and [param column] will moved to the end of the inserted text, along with all carets after it.
		If [param before_selection_end] is [code]true[/code], selections that end at [param line] and [param column] will be extended to the end of the inserted text. These parameters can be used to insert text inside of or outside of selections.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1881564334)
	@:hash_compatibility(null)
	@:nativeName("insert_text")
	@:argMeta(1, ":meta"("int32"))
	@:argMeta(2, ":meta"("int32"))
	@:argMeta(3, ":default_value"("true"))
	#if gdscript @:argMeta(3, ":noNullPad"("true")) #end
	@:argMeta(4, ":default_value"("false"))
	#if gdscript @:argMeta(4, ":noNullPad"("false")) #end
	public function insert_text(text:String, @:meta("int32") line:Int, @:meta("int32") column:Int, @:default_value("true") #if gdscript @:noNullPad("true") #end before_selection_begin:Bool = true, @:default_value("false") #if gdscript @:noNullPad("false") #end before_selection_end:Bool = false):Void;
	/**
		Removes text between the given positions.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4275841770.)
	@:hash_compatibility(null)
	@:nativeName("remove_text")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	@:argMeta(2, ":meta"("int32"))
	@:argMeta(3, ":meta"("int32"))
	public function remove_text(@:meta("int32") from_line:Int, @:meta("int32") from_column:Int, @:meta("int32") to_line:Int, @:meta("int32") to_column:Int):Void;
	/**
		Returns the last unhidden line in the entire [TextEdit].
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_last_unhidden_line")
	public function get_last_unhidden_line():Int;
	/**
		Returns the count to the next visible line from [param line] to [code]line + visible_amount[/code]. Can also count backwards. For example if a [TextEdit] has 5 lines with lines 2 and 3 hidden, calling this with [code]line = 1, visible_amount = 1[/code] would return 3.
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3175239445.)
	@:hash_compatibility(null)
	@:nativeName("get_next_visible_line_offset_from")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	public function get_next_visible_line_offset_from(@:meta("int32") line:Int, @:meta("int32") visible_amount:Int):Int;
	/**
		Similar to [method get_next_visible_line_offset_from], but takes into account the line wrap indexes. In the returned vector, [code]x[/code] is the line, [code]y[/code] is the wrap index.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3386475622.)
	@:hash_compatibility(null)
	@:nativeName("get_next_visible_line_index_offset_from")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	@:argMeta(2, ":meta"("int32"))
	public function get_next_visible_line_index_offset_from(@:meta("int32") line:Int, @:meta("int32") wrap_index:Int, @:meta("int32") visible_amount:Int):godot.Vector2i;
	/**
		Called when the user presses the backspace key. Can be overridden with [method _backspace].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1025054187)
	@:hash_compatibility(null)
	@:nativeName("backspace")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(0, ":default_value"("-1"))
	#if gdscript @:argMeta(0, ":noNullPad"("-1")) #end
	public function backspace(@:meta("int32") @:default_value("-1") #if gdscript @:noNullPad("-1") #end caret_index:Int = -1):Void;
	/**
		Cut's the current selection. Can be overridden with [method _cut].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1025054187)
	@:hash_compatibility(null)
	@:nativeName("cut")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(0, ":default_value"("-1"))
	#if gdscript @:argMeta(0, ":noNullPad"("-1")) #end
	public function cut(@:meta("int32") @:default_value("-1") #if gdscript @:noNullPad("-1") #end caret_index:Int = -1):Void;
	/**
		Copies the current text selection. Can be overridden with [method _copy].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1025054187)
	@:hash_compatibility(null)
	@:nativeName("copy")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(0, ":default_value"("-1"))
	#if gdscript @:argMeta(0, ":noNullPad"("-1")) #end
	public function copy(@:meta("int32") @:default_value("-1") #if gdscript @:noNullPad("-1") #end caret_index:Int = -1):Void;
	/**
		Paste at the current location. Can be overridden with [method _paste].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1025054187)
	@:hash_compatibility(null)
	@:nativeName("paste")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(0, ":default_value"("-1"))
	#if gdscript @:argMeta(0, ":noNullPad"("-1")) #end
	public function paste(@:meta("int32") @:default_value("-1") #if gdscript @:noNullPad("-1") #end caret_index:Int = -1):Void;
	/**
		Pastes the primary clipboard.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1025054187)
	@:hash_compatibility(null)
	@:nativeName("paste_primary_clipboard")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(0, ":default_value"("-1"))
	#if gdscript @:argMeta(0, ":noNullPad"("-1")) #end
	public function paste_primary_clipboard(@:meta("int32") @:default_value("-1") #if gdscript @:noNullPad("-1") #end caret_index:Int = -1):Void;
	/**
		Starts an action, will end the current action if [param action] is different.
		An action will also end after a call to [method end_action], after [member ProjectSettings.gui/timers/text_edit_idle_detect_sec] is triggered or a new undoable step outside the [method start_action] and [method end_action] calls.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2834827583.)
	@:hash_compatibility(null)
	@:nativeName("start_action")
	public function start_action(action:godot.TextEdit_EditAction):Void;
	/**
		Marks the end of steps in the current action started with [method start_action].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("end_action")
	public function end_action():Void;
	/**
		Starts a multipart edit. All edits will be treated as one action until [method end_complex_operation] is called.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("begin_complex_operation")
	public function begin_complex_operation():Void;
	/**
		Ends a multipart edit, started with [method begin_complex_operation]. If called outside a complex operation, the current operation is pushed onto the undo/redo stack.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("end_complex_operation")
	public function end_complex_operation():Void;
	/**
		Returns [code]true[/code] if an "undo" action is available.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("has_undo")
	public function has_undo():Bool;
	/**
		Returns [code]true[/code] if a "redo" action is available.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("has_redo")
	public function has_redo():Bool;
	/**
		Perform undo operation.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("undo")
	public function undo():Void;
	/**
		Perform redo operation.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("redo")
	public function redo():Void;
	/**
		Clears the undo history.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("clear_undo_history")
	public function clear_undo_history():Void;
	/**
		Tag the current version as saved.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("tag_saved_version")
	public function tag_saved_version():Void;
	/**
		Returns the current version of the [TextEdit]. The version is a count of recorded operations by the undo/redo history.
	**/
	@:return_value_meta("uint32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_version")
	public function get_version():Int;
	/**
		Returns the last tagged saved version from [method tag_saved_version].
	**/
	@:return_value_meta("uint32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_saved_version")
	public function get_saved_version():Int;
	/**
		Sets the search text. See [method set_search_flags].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(83702148)
	@:hash_compatibility(null)
	@:nativeName("set_search_text")
	public function set_search_text(search_text:String):Void;
	/**
		Sets the search [param flags]. This is used with [method set_search_text] to highlight occurrences of the searched text. Search flags can be specified from the [enum SearchFlags] enum.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_search_flags")
	@:argMeta(0, ":meta"("uint32"))
	public function set_search_flags(@:meta("uint32") flags:Int):Void;
	/**
		Perform a search inside the text. Search flags can be specified in the [enum SearchFlags] enum.
		In the returned vector, [code]x[/code] is the column, [code]y[/code] is the line. If no results are found, both are equal to [code]-1[/code].
		[codeblocks]
		[gdscript]
		var result = search("print", SEARCH_WHOLE_WORDS, 0, 0)
		if result.x != -1:
			# Result found.
			var line_number = result.y
			var column_number = result.x
		[/gdscript]
		[csharp]
		Vector2I result = Search("print", (uint)TextEdit.SearchFlags.WholeWords, 0, 0);
		if (result.X != -1)
		{
			// Result found.
			int lineNumber = result.Y;
			int columnNumber = result.X;
		}
		[/csharp]
		[/codeblocks]
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1203739136)
	@:hash_compatibility(null)
	@:nativeName("search")
	@:argMeta(1, ":meta"("uint32"))
	@:argMeta(2, ":meta"("int32"))
	@:argMeta(3, ":meta"("int32"))
	public function search(text:String, @:meta("uint32") flags:Int, @:meta("int32") from_line:Int, @:meta("int32") from_column:Int):godot.Vector2i;
	/**
		Provide custom tooltip text. The callback method must take the following args: [code]hovered_word: String[/code].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1611583062)
	@:hash_compatibility(null)
	@:nativeName("set_tooltip_request_func")
	public function set_tooltip_request_func(callback:godot.Callable):Void;
	/**
		Returns the local mouse position adjusted for the text direction.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3341600327.)
	@:hash_compatibility(null)
	@:nativeName("get_local_mouse_pos")
	public function get_local_mouse_pos():godot.Vector2;
	/**
		Returns the word at [param position].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3674420000.)
	@:hash_compatibility(null)
	@:nativeName("get_word_at_pos")
	public function get_word_at_pos(position:godot.Vector2):String;
	/**
		Returns the line and column at the given position. In the returned vector, [code]x[/code] is the column and [code]y[/code] is the line.
		If [param clamp_line] is [code]false[/code] and [param position] is below the last line, [code]Vector2i(-1, -1)[/code] is returned.
		If [param clamp_column] is [code]false[/code] and [param position] is outside the column range of the line, [code]Vector2i(-1, -1)[/code] is returned.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3472935744.)
	@:hash_compatibility([239517838, 850652858])
	@:nativeName("get_line_column_at_pos")
	@:argMeta(1, ":default_value"("true"))
	#if gdscript @:argMeta(1, ":noNullPad"("true")) #end
	@:argMeta(2, ":default_value"("true"))
	#if gdscript @:argMeta(2, ":noNullPad"("true")) #end
	public function get_line_column_at_pos(position:godot.Vector2i, @:default_value("true") #if gdscript @:noNullPad("true") #end clamp_line:Bool = true, @:default_value("true") #if gdscript @:noNullPad("true") #end clamp_column:Bool = true):godot.Vector2i;
	/**
		Returns the local position for the given [param line] and [param column]. If [code]x[/code] or [code]y[/code] of the returned vector equal [code]-1[/code], the position is outside of the viewable area of the control.
		[b]Note:[/b] The Y position corresponds to the bottom side of the line. Use [method get_rect_at_line_column] to get the top side position.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(410388347)
	@:hash_compatibility(null)
	@:nativeName("get_pos_at_line_column")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	public function get_pos_at_line_column(@:meta("int32") line:Int, @:meta("int32") column:Int):godot.Vector2i;
	/**
		Returns the local position and size for the grapheme at the given [param line] and [param column]. If [code]x[/code] or [code]y[/code] position of the returned rect equal [code]-1[/code], the position is outside of the viewable area of the control.
		[b]Note:[/b] The Y position of the returned rect corresponds to the top side of the line, unlike [method get_pos_at_line_column] which returns the bottom side.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3256618057.)
	@:hash_compatibility(null)
	@:nativeName("get_rect_at_line_column")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	public function get_rect_at_line_column(@:meta("int32") line:Int, @:meta("int32") column:Int):godot.Rect2i;
	/**
		Returns the equivalent minimap line at [param position].
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2485466453.)
	@:hash_compatibility(null)
	@:nativeName("get_minimap_line_at_pos")
	public function get_minimap_line_at_pos(position:godot.Vector2i):Int;
	/**
		Returns [code]true[/code] if the user is dragging their mouse for scrolling, selecting, or text dragging.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_dragging_cursor")
	public function is_dragging_cursor():Bool;
	/**
		Returns [code]true[/code] if the mouse is over a selection. If [param edges] is [code]true[/code], the edges are considered part of the selection.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1840282309)
	@:hash_compatibility([1099474134])
	@:nativeName("is_mouse_over_selection")
	@:argMeta(1, ":meta"("int32"))
	@:argMeta(1, ":default_value"("-1"))
	#if gdscript @:argMeta(1, ":noNullPad"("-1")) #end
	public function is_mouse_over_selection(edges:Bool, @:meta("int32") @:default_value("-1") #if gdscript @:noNullPad("-1") #end caret_index:Int = -1):Bool;
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1211596914)
	@:hash_compatibility(null)
	@:nativeName("set_caret_type")
	public function set_caret_type(type:godot.TextEdit_CaretType):Void;
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2830252959.)
	@:hash_compatibility(null)
	@:nativeName("get_caret_type")
	public function get_caret_type():godot.TextEdit_CaretType;
#if use_properties
	public extern inline function set_caret_blink(v: Bool): Bool {
		set_caret_blink_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_caret_blink_enabled")
	@:native("set_caret_blink")
	public function set_caret_blink_impl(enable:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_caret_blink_enabled")
	@:native("set_caret_blink_enabled")
	public function set_caret_blink(enable:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_caret_blink_enabled")
	@:native("is_caret_blink_enabled")
	public function get_caret_blink():Bool;
#if use_properties
	public extern inline function set_caret_blink_interval(v: Float): Float {
		set_caret_blink_interval_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_caret_blink_interval")
	@:native("set_caret_blink_interval")
	@:argMeta(0, ":meta"("float"))
	public function set_caret_blink_interval_impl(@:meta("float") interval:Float):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_caret_blink_interval")
	@:argMeta(0, ":meta"("float"))
	public function set_caret_blink_interval(@:meta("float") interval:Float):Void;

#end
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1740695150)
	@:hash_compatibility(null)
	@:nativeName("get_caret_blink_interval")
	public function get_caret_blink_interval():Float;
#if use_properties
	public extern inline function set_caret_draw_when_editable_disabled(v: Bool): Bool {
		set_caret_draw_when_editable_disabled_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_draw_caret_when_editable_disabled")
	@:native("set_caret_draw_when_editable_disabled")
	public function set_caret_draw_when_editable_disabled_impl(enable:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_draw_caret_when_editable_disabled")
	@:native("set_draw_caret_when_editable_disabled")
	public function set_caret_draw_when_editable_disabled(enable:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_drawing_caret_when_editable_disabled")
	@:native("is_drawing_caret_when_editable_disabled")
	public function get_caret_draw_when_editable_disabled():Bool;
#if use_properties
	public extern inline function set_caret_move_on_right_click(v: Bool): Bool {
		set_caret_move_on_right_click_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_move_caret_on_right_click_enabled")
	@:native("set_caret_move_on_right_click")
	public function set_caret_move_on_right_click_impl(enable:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_move_caret_on_right_click_enabled")
	@:native("set_move_caret_on_right_click_enabled")
	public function set_caret_move_on_right_click(enable:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_move_caret_on_right_click_enabled")
	@:native("is_move_caret_on_right_click_enabled")
	public function get_caret_move_on_right_click():Bool;
#if use_properties
	public extern inline function set_caret_mid_grapheme(v: Bool): Bool {
		set_caret_mid_grapheme_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_caret_mid_grapheme_enabled")
	@:native("set_caret_mid_grapheme")
	public function set_caret_mid_grapheme_impl(enabled:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_caret_mid_grapheme_enabled")
	@:native("set_caret_mid_grapheme_enabled")
	public function set_caret_mid_grapheme(enabled:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_caret_mid_grapheme_enabled")
	@:native("is_caret_mid_grapheme_enabled")
	public function get_caret_mid_grapheme():Bool;
#if use_properties
	public extern inline function set_caret_multiple(v: Bool): Bool {
		set_caret_multiple_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_multiple_carets_enabled")
	@:native("set_caret_multiple")
	public function set_caret_multiple_impl(enabled:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_multiple_carets_enabled")
	@:native("set_multiple_carets_enabled")
	public function set_caret_multiple(enabled:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_multiple_carets_enabled")
	@:native("is_multiple_carets_enabled")
	public function get_caret_multiple():Bool;
	/**
		Adds a new caret at the given location. Returns the index of the new caret, or [code]-1[/code] if the location is invalid.
	**/
	@:return_value_meta("int32")
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(50157827)
	@:hash_compatibility(null)
	@:nativeName("add_caret")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	public function add_caret(@:meta("int32") line:Int, @:meta("int32") column:Int):Int;
	/**
		Removes the given caret index.
		[b]Note:[/b] This can result in adjustment of all other caret indices.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("remove_caret")
	@:argMeta(0, ":meta"("int32"))
	public function remove_caret(@:meta("int32") caret:Int):Void;
	/**
		Removes all additional carets.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("remove_secondary_carets")
	public function remove_secondary_carets():Void;
	/**
		Returns the number of carets in this [TextEdit].
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_caret_count")
	public function get_caret_count():Int;
	/**
		Adds an additional caret above or below every caret. If [param below] is [code]true[/code] the new caret will be added below and above otherwise.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("add_caret_at_carets")
	public function add_caret_at_carets(below:Bool):Void;
	/**
		Returns the carets sorted by selection beginning from lowest line and column to highest (from top to bottom of text).
		If [param include_ignored_carets] is [code]false[/code], carets from [method multicaret_edit_ignore_caret] will be ignored.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2131714034)
	@:hash_compatibility(null)
	@:nativeName("get_sorted_carets")
	@:argMeta(0, ":default_value"("false"))
	#if gdscript @:argMeta(0, ":noNullPad"("false")) #end
	public function get_sorted_carets(@:default_value("false") #if gdscript @:noNullPad("false") #end include_ignored_carets:Bool = false):godot.PackedInt32Array;
	/**
		Collapse all carets in the given range to the [param from_line] and [param from_column] position.
		[param inclusive] applies to both ends.
		If [method is_in_mulitcaret_edit] is [code]true[/code], carets that are collapsed will be [code]true[/code] for [method multicaret_edit_ignore_caret].
		[method merge_overlapping_carets] will be called if any carets were collapsed.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(228654177)
	@:hash_compatibility(null)
	@:nativeName("collapse_carets")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	@:argMeta(2, ":meta"("int32"))
	@:argMeta(3, ":meta"("int32"))
	@:argMeta(4, ":default_value"("false"))
	#if gdscript @:argMeta(4, ":noNullPad"("false")) #end
	public function collapse_carets(@:meta("int32") from_line:Int, @:meta("int32") from_column:Int, @:meta("int32") to_line:Int, @:meta("int32") to_column:Int, @:default_value("false") #if gdscript @:noNullPad("false") #end inclusive:Bool = false):Void;
	/**
		Merges any overlapping carets. Will favor the newest caret, or the caret with a selection.
		If [method is_in_mulitcaret_edit] is [code]true[/code], the merge will be queued to happen at the end of the multicaret edit. See [method begin_multicaret_edit] and [method end_multicaret_edit].
		[b]Note:[/b] This is not called when a caret changes position but after certain actions, so it is possible to get into a state where carets overlap.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("merge_overlapping_carets")
	public function merge_overlapping_carets():Void;
	/**
		Starts an edit for multiple carets. The edit must be ended with [method end_multicaret_edit]. Multicaret edits can be used to edit text at multiple carets and delay merging the carets until the end, so the caret indexes aren't affected immediately. [method begin_multicaret_edit] and [method end_multicaret_edit] can be nested, and the merge will happen at the last [method end_multicaret_edit].
		[codeblock]
		begin_complex_operation()
		begin_multicaret_edit()
		for i in range(get_caret_count()):
			if multicaret_edit_ignore_caret(i):
				continue
			# Logic here.
		end_multicaret_edit()
		end_complex_operation()
		[/codeblock]
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("begin_multicaret_edit")
	public function begin_multicaret_edit():Void;
	/**
		Ends an edit for multiple carets, that was started with [method begin_multicaret_edit]. If this was the last [method end_multicaret_edit] and [method merge_overlapping_carets] was called, carets will be merged.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("end_multicaret_edit")
	public function end_multicaret_edit():Void;
	/**
		Returns [code]true[/code] if a [method begin_multicaret_edit] has been called and [method end_multicaret_edit] has not yet been called.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_in_mulitcaret_edit")
	public function is_in_mulitcaret_edit():Bool;
	/**
		Returns [code]true[/code] if the given [param caret_index] should be ignored as part of a multicaret edit. See [method begin_multicaret_edit] and [method end_multicaret_edit]. Carets that should be ignored are ones that were part of removed text and will likely be merged at the end of the edit, or carets that were added during the edit.
		It is recommended to [code]continue[/code] within a loop iterating on multiple carets if a caret should be ignored.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1116898809)
	@:hash_compatibility(null)
	@:nativeName("multicaret_edit_ignore_caret")
	@:argMeta(0, ":meta"("int32"))
	public function multicaret_edit_ignore_caret(@:meta("int32") caret_index:Int):Bool;
	/**
		Returns [code]true[/code] if the caret is visible, [code]false[/code] otherwise. A caret will be considered hidden if it is outside the scrollable area when scrolling is enabled.
		[b]Note:[/b] [method is_caret_visible] does not account for a caret being off-screen if it is still within the scrollable area. It will return [code]true[/code] even if the caret is off-screen as long as it meets [TextEdit]'s own conditions for being visible. This includes uses of [member scroll_fit_content_width] and [member scroll_fit_content_height] that cause the [TextEdit] to expand beyond the viewport's bounds.
		[b]Note:[/b] This method does [i]not[/i] guarantee an accurate visibility check immediately after setting the caret position. The correct value may only be available in the next frame after the [TextEdit] has finished drawing. This also applies to any operation that causes the [TextEdit] to change in size.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1051549951)
	@:hash_compatibility(null)
	@:nativeName("is_caret_visible")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(0, ":default_value"("0"))
	#if gdscript @:argMeta(0, ":noNullPad"("0")) #end
	public function is_caret_visible(@:meta("int32") @:default_value("0") #if gdscript @:noNullPad("0") #end caret_index:Int = 0):Bool;
	/**
		Returns the caret pixel draw position.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(478253731)
	@:hash_compatibility(null)
	@:nativeName("get_caret_draw_pos")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(0, ":default_value"("0"))
	#if gdscript @:argMeta(0, ":noNullPad"("0")) #end
	public function get_caret_draw_pos(@:meta("int32") @:default_value("0") #if gdscript @:noNullPad("0") #end caret_index:Int = 0):godot.Vector2;
	/**
		Moves the caret to the specified [param line] index. The caret column will be moved to the same visual position it was at the last time [method set_caret_column] was called, or clamped to the end of the line.
		If [param adjust_viewport] is [code]true[/code], the viewport will center at the caret position after the move occurs.
		If [param can_be_hidden] is [code]true[/code], the specified [param line] can be hidden.
		If [param wrap_index] is [code]-1[/code], the caret column will be clamped to the [param line]'s length. If [param wrap_index] is greater than [code]-1[/code], the column will be moved to attempt to match the visual x position on the line's [param wrap_index] to the position from the last time [method set_caret_column] was called.
		[b]Note:[/b] If supporting multiple carets this will not check for any overlap. See [method merge_overlapping_carets].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1302582944)
	@:hash_compatibility([1413195636])
	@:nativeName("set_caret_line")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":default_value"("true"))
	#if gdscript @:argMeta(1, ":noNullPad"("true")) #end
	@:argMeta(2, ":default_value"("true"))
	#if gdscript @:argMeta(2, ":noNullPad"("true")) #end
	@:argMeta(3, ":meta"("int32"))
	@:argMeta(3, ":default_value"("0"))
	#if gdscript @:argMeta(3, ":noNullPad"("0")) #end
	@:argMeta(4, ":meta"("int32"))
	@:argMeta(4, ":default_value"("0"))
	#if gdscript @:argMeta(4, ":noNullPad"("0")) #end
	public function set_caret_line(@:meta("int32") line:Int, @:default_value("true") #if gdscript @:noNullPad("true") #end adjust_viewport:Bool = true, @:default_value("true") #if gdscript @:noNullPad("true") #end can_be_hidden:Bool = true, @:meta("int32") @:default_value("0") #if gdscript @:noNullPad("0") #end wrap_index:Int = 0, @:meta("int32") @:default_value("0") #if gdscript @:noNullPad("0") #end caret_index:Int = 0):Void;
	/**
		Returns the line the editing caret is on.
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1591665591)
	@:hash_compatibility(null)
	@:nativeName("get_caret_line")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(0, ":default_value"("0"))
	#if gdscript @:argMeta(0, ":noNullPad"("0")) #end
	public function get_caret_line(@:meta("int32") @:default_value("0") #if gdscript @:noNullPad("0") #end caret_index:Int = 0):Int;
	/**
		Moves the caret to the specified [param column] index.
		If [param adjust_viewport] is [code]true[/code], the viewport will center at the caret position after the move occurs.
		[b]Note:[/b] If supporting multiple carets this will not check for any overlap. See [method merge_overlapping_carets].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3796796178.)
	@:hash_compatibility([1071284433])
	@:nativeName("set_caret_column")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":default_value"("true"))
	#if gdscript @:argMeta(1, ":noNullPad"("true")) #end
	@:argMeta(2, ":meta"("int32"))
	@:argMeta(2, ":default_value"("0"))
	#if gdscript @:argMeta(2, ":noNullPad"("0")) #end
	public function set_caret_column(@:meta("int32") column:Int, @:default_value("true") #if gdscript @:noNullPad("true") #end adjust_viewport:Bool = true, @:meta("int32") @:default_value("0") #if gdscript @:noNullPad("0") #end caret_index:Int = 0):Void;
	/**
		Returns the column the editing caret is at.
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1591665591)
	@:hash_compatibility(null)
	@:nativeName("get_caret_column")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(0, ":default_value"("0"))
	#if gdscript @:argMeta(0, ":noNullPad"("0")) #end
	public function get_caret_column(@:meta("int32") @:default_value("0") #if gdscript @:noNullPad("0") #end caret_index:Int = 0):Int;
	/**
		Returns the correct column at the end of a composite character like ❤️‍🩹 (mending heart; Unicode: [code]U+2764 U+FE0F U+200D U+1FA79[/code]) which is comprised of more than one Unicode code point, if the caret is at the start of the composite character. Also returns the correct column with the caret at mid grapheme and for non-composite characters.
		[b]Note:[/b] To check at caret location use [code]get_next_composite_character_column(get_caret_line(), get_caret_column())[/code]
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3175239445.)
	@:hash_compatibility(null)
	@:nativeName("get_next_composite_character_column")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	public function get_next_composite_character_column(@:meta("int32") line:Int, @:meta("int32") column:Int):Int;
	/**
		Returns the correct column at the start of a composite character like ❤️‍🩹 (mending heart; Unicode: [code]U+2764 U+FE0F U+200D U+1FA79[/code]) which is comprised of more than one Unicode code point, if the caret is at the end of the composite character. Also returns the correct column with the caret at mid grapheme and for non-composite characters.
		[b]Note:[/b] To check at caret location use [code]get_previous_composite_character_column(get_caret_line(), get_caret_column())[/code]
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3175239445.)
	@:hash_compatibility(null)
	@:nativeName("get_previous_composite_character_column")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	public function get_previous_composite_character_column(@:meta("int32") line:Int, @:meta("int32") column:Int):Int;
	/**
		Returns the wrap index the editing caret is on.
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1591665591)
	@:hash_compatibility(null)
	@:nativeName("get_caret_wrap_index")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(0, ":default_value"("0"))
	#if gdscript @:argMeta(0, ":noNullPad"("0")) #end
	public function get_caret_wrap_index(@:meta("int32") @:default_value("0") #if gdscript @:noNullPad("0") #end caret_index:Int = 0):Int;
	/**
		Returns a [String] text with the word under the caret's location.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3929349208.)
	@:hash_compatibility(null)
	@:nativeName("get_word_under_caret")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(0, ":default_value"("-1"))
	#if gdscript @:argMeta(0, ":noNullPad"("-1")) #end
	public function get_word_under_caret(@:meta("int32") @:default_value("-1") #if gdscript @:noNullPad("-1") #end caret_index:Int = -1):String;
#if use_properties
	public extern inline function set_use_default_word_separators(v: Bool): Bool {
		set_use_default_word_separators_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_use_default_word_separators")
	@:native("set_use_default_word_separators")
	public function set_use_default_word_separators_impl(enabled:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_use_default_word_separators")
	public function set_use_default_word_separators(enabled:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_default_word_separators_enabled")
	@:native("is_default_word_separators_enabled")
	public function get_use_default_word_separators():Bool;
#if use_properties
	public extern inline function set_use_custom_word_separators(v: Bool): Bool {
		set_use_custom_word_separators_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_use_custom_word_separators")
	@:native("set_use_custom_word_separators")
	public function set_use_custom_word_separators_impl(enabled:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_use_custom_word_separators")
	public function set_use_custom_word_separators(enabled:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_custom_word_separators_enabled")
	@:native("is_custom_word_separators_enabled")
	public function get_use_custom_word_separators():Bool;
#if use_properties
	public extern inline function set_custom_word_separators(v: String): String {
		set_custom_word_separators_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(83702148)
	@:hash_compatibility(null)
	@:nativeName("set_custom_word_separators")
	@:native("set_custom_word_separators")
	public function set_custom_word_separators_impl(custom_word_separators:String):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(83702148)
	@:hash_compatibility(null)
	@:nativeName("set_custom_word_separators")
	public function set_custom_word_separators(custom_word_separators:String):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(201670096)
	@:hash_compatibility(null)
	@:nativeName("get_custom_word_separators")
	public function get_custom_word_separators():String;
#if use_properties
	public extern inline function set_selecting_enabled(v: Bool): Bool {
		set_selecting_enabled_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_selecting_enabled")
	@:native("set_selecting_enabled")
	public function set_selecting_enabled_impl(enable:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_selecting_enabled")
	public function set_selecting_enabled(enable:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_selecting_enabled")
	@:native("is_selecting_enabled")
	public function get_selecting_enabled():Bool;
#if use_properties
	public extern inline function set_deselect_on_focus_loss_enabled(v: Bool): Bool {
		set_deselect_on_focus_loss_enabled_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_deselect_on_focus_loss_enabled")
	@:native("set_deselect_on_focus_loss_enabled")
	public function set_deselect_on_focus_loss_enabled_impl(enable:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_deselect_on_focus_loss_enabled")
	public function set_deselect_on_focus_loss_enabled(enable:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_deselect_on_focus_loss_enabled")
	@:native("is_deselect_on_focus_loss_enabled")
	public function get_deselect_on_focus_loss_enabled():Bool;
#if use_properties
	public extern inline function set_drag_and_drop_selection_enabled(v: Bool): Bool {
		set_drag_and_drop_selection_enabled_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_drag_and_drop_selection_enabled")
	@:native("set_drag_and_drop_selection_enabled")
	public function set_drag_and_drop_selection_enabled_impl(enable:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_drag_and_drop_selection_enabled")
	public function set_drag_and_drop_selection_enabled(enable:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_drag_and_drop_selection_enabled")
	@:native("is_drag_and_drop_selection_enabled")
	public function get_drag_and_drop_selection_enabled():Bool;
	/**
		Sets the current selection mode.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1658801786)
	@:hash_compatibility([1443345937, 2920622473.])
	@:nativeName("set_selection_mode")
	public function set_selection_mode(mode:godot.TextEdit_SelectionMode):Void;
	/**
		Returns the current selection mode.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3750106938.)
	@:hash_compatibility(null)
	@:nativeName("get_selection_mode")
	public function get_selection_mode():godot.TextEdit_SelectionMode;
	/**
		Select all the text.
		If [member selecting_enabled] is [code]false[/code], no selection will occur.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("select_all")
	public function select_all():Void;
	/**
		Selects the word under the caret.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1025054187)
	@:hash_compatibility(null)
	@:nativeName("select_word_under_caret")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(0, ":default_value"("-1"))
	#if gdscript @:argMeta(0, ":noNullPad"("-1")) #end
	public function select_word_under_caret(@:meta("int32") @:default_value("-1") #if gdscript @:noNullPad("-1") #end caret_index:Int = -1):Void;
	/**
		Adds a selection and a caret for the next occurrence of the current selection. If there is no active selection, selects word under caret.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("add_selection_for_next_occurrence")
	public function add_selection_for_next_occurrence():Void;
	/**
		Moves a selection and a caret for the next occurrence of the current selection. If there is no active selection, moves to the next occurrence of the word under caret.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("skip_selection_for_next_occurrence")
	public function skip_selection_for_next_occurrence():Void;
	/**
		Selects text from [param origin_line] and [param origin_column] to [param caret_line] and [param caret_column] for the given [param caret_index]. This moves the selection origin and the caret. If the positions are the same, the selection will be deselected.
		If [member selecting_enabled] is [code]false[/code], no selection will occur.
		[b]Note:[/b] If supporting multiple carets this will not check for any overlap. See [method merge_overlapping_carets].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2560984452.)
	@:hash_compatibility([4269665324.])
	@:nativeName("select")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	@:argMeta(2, ":meta"("int32"))
	@:argMeta(3, ":meta"("int32"))
	@:argMeta(4, ":meta"("int32"))
	@:argMeta(4, ":default_value"("0"))
	#if gdscript @:argMeta(4, ":noNullPad"("0")) #end
	public function select(@:meta("int32") origin_line:Int, @:meta("int32") origin_column:Int, @:meta("int32") caret_line:Int, @:meta("int32") caret_column:Int, @:meta("int32") @:default_value("0") #if gdscript @:noNullPad("0") #end caret_index:Int = 0):Void;
	/**
		Returns [code]true[/code] if the user has selected text.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2824505868.)
	@:hash_compatibility(null)
	@:nativeName("has_selection")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(0, ":default_value"("-1"))
	#if gdscript @:argMeta(0, ":noNullPad"("-1")) #end
	public function has_selection(@:meta("int32") @:default_value("-1") #if gdscript @:noNullPad("-1") #end caret_index:Int = -1):Bool;
	/**
		Returns the text inside the selection of a caret, or all the carets if [param caret_index] is its default value [code]-1[/code].
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2309358862.)
	@:hash_compatibility(null)
	@:nativeName("get_selected_text")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(0, ":default_value"("-1"))
	#if gdscript @:argMeta(0, ":noNullPad"("-1")) #end
	public function get_selected_text(@:meta("int32") @:default_value("-1") #if gdscript @:noNullPad("-1") #end caret_index:Int = -1):String;
	/**
		Returns the caret index of the selection at the given [param line] and [param column], or [code]-1[/code] if there is none.
		If [param include_edges] is [code]false[/code], the position must be inside the selection and not at either end. If [param only_selections] is [code]false[/code], carets without a selection will also be considered.
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1810224333)
	@:hash_compatibility(null)
	@:nativeName("get_selection_at_line_column")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	@:argMeta(2, ":default_value"("true"))
	#if gdscript @:argMeta(2, ":noNullPad"("true")) #end
	@:argMeta(3, ":default_value"("true"))
	#if gdscript @:argMeta(3, ":noNullPad"("true")) #end
	public function get_selection_at_line_column(@:meta("int32") line:Int, @:meta("int32") column:Int, @:default_value("true") #if gdscript @:noNullPad("true") #end include_edges:Bool = true, @:default_value("true") #if gdscript @:noNullPad("true") #end only_selections:Bool = true):Int;
	/**
		Returns an [Array] of line ranges where [code]x[/code] is the first line and [code]y[/code] is the last line. All lines within these ranges will have a caret on them or be part of a selection. Each line will only be part of one line range, even if it has multiple carets on it.
		If a selection's end column ([method get_selection_to_column]) is at column [code]0[/code], that line will not be included. If a selection begins on the line after another selection ends and [param merge_adjacent] is [code]true[/code], or they begin and end on the same line, one line range will include both selections.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2393089247.)
	@:hash_compatibility(null)
	@:nativeName("get_line_ranges_from_carets")
	@:argMeta(0, ":default_value"("false"))
	#if gdscript @:argMeta(0, ":noNullPad"("false")) #end
	@:argMeta(1, ":default_value"("true"))
	#if gdscript @:argMeta(1, ":noNullPad"("true")) #end
	public function get_line_ranges_from_carets(@:default_value("false") #if gdscript @:noNullPad("false") #end only_selections:Bool = false, @:default_value("true") #if gdscript @:noNullPad("true") #end merge_adjacent:Bool = true):Array<godot.Vector2i>;
	/**
		Returns the origin line of the selection. This is the opposite end from the caret.
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1591665591)
	@:hash_compatibility(null)
	@:nativeName("get_selection_origin_line")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(0, ":default_value"("0"))
	#if gdscript @:argMeta(0, ":noNullPad"("0")) #end
	public function get_selection_origin_line(@:meta("int32") @:default_value("0") #if gdscript @:noNullPad("0") #end caret_index:Int = 0):Int;
	/**
		Returns the origin column of the selection. This is the opposite end from the caret.
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1591665591)
	@:hash_compatibility(null)
	@:nativeName("get_selection_origin_column")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(0, ":default_value"("0"))
	#if gdscript @:argMeta(0, ":noNullPad"("0")) #end
	public function get_selection_origin_column(@:meta("int32") @:default_value("0") #if gdscript @:noNullPad("0") #end caret_index:Int = 0):Int;
	/**
		Sets the selection origin line to the [param line] for the given [param caret_index]. If the selection origin is moved to the caret position, the selection will deselect.
		If [param can_be_hidden] is [code]false[/code], The line will be set to the nearest unhidden line below or above.
		If [param wrap_index] is [code]-1[/code], the selection origin column will be clamped to the [param line]'s length. If [param wrap_index] is greater than [code]-1[/code], the column will be moved to attempt to match the visual x position on the line's [param wrap_index] to the position from the last time [method set_selection_origin_column] or [method select] was called.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(195434140)
	@:hash_compatibility(null)
	@:nativeName("set_selection_origin_line")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":default_value"("true"))
	#if gdscript @:argMeta(1, ":noNullPad"("true")) #end
	@:argMeta(2, ":meta"("int32"))
	@:argMeta(2, ":default_value"("-1"))
	#if gdscript @:argMeta(2, ":noNullPad"("-1")) #end
	@:argMeta(3, ":meta"("int32"))
	@:argMeta(3, ":default_value"("0"))
	#if gdscript @:argMeta(3, ":noNullPad"("0")) #end
	public function set_selection_origin_line(@:meta("int32") line:Int, @:default_value("true") #if gdscript @:noNullPad("true") #end can_be_hidden:Bool = true, @:meta("int32") @:default_value("-1") #if gdscript @:noNullPad("-1") #end wrap_index:Int = -1, @:meta("int32") @:default_value("0") #if gdscript @:noNullPad("0") #end caret_index:Int = 0):Void;
	/**
		Sets the selection origin column to the [param column] for the given [param caret_index]. If the selection origin is moved to the caret position, the selection will deselect.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2230941749.)
	@:hash_compatibility(null)
	@:nativeName("set_selection_origin_column")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	@:argMeta(1, ":default_value"("0"))
	#if gdscript @:argMeta(1, ":noNullPad"("0")) #end
	public function set_selection_origin_column(@:meta("int32") column:Int, @:meta("int32") @:default_value("0") #if gdscript @:noNullPad("0") #end caret_index:Int = 0):Void;
	/**
		Returns the selection begin line. Returns the caret line if there is no selection.
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1591665591)
	@:hash_compatibility(null)
	@:nativeName("get_selection_from_line")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(0, ":default_value"("0"))
	#if gdscript @:argMeta(0, ":noNullPad"("0")) #end
	public function get_selection_from_line(@:meta("int32") @:default_value("0") #if gdscript @:noNullPad("0") #end caret_index:Int = 0):Int;
	/**
		Returns the selection begin column. Returns the caret column if there is no selection.
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1591665591)
	@:hash_compatibility(null)
	@:nativeName("get_selection_from_column")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(0, ":default_value"("0"))
	#if gdscript @:argMeta(0, ":noNullPad"("0")) #end
	public function get_selection_from_column(@:meta("int32") @:default_value("0") #if gdscript @:noNullPad("0") #end caret_index:Int = 0):Int;
	/**
		Returns the selection end line. Returns the caret line if there is no selection.
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1591665591)
	@:hash_compatibility(null)
	@:nativeName("get_selection_to_line")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(0, ":default_value"("0"))
	#if gdscript @:argMeta(0, ":noNullPad"("0")) #end
	public function get_selection_to_line(@:meta("int32") @:default_value("0") #if gdscript @:noNullPad("0") #end caret_index:Int = 0):Int;
	/**
		Returns the selection end column. Returns the caret column if there is no selection.
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1591665591)
	@:hash_compatibility(null)
	@:nativeName("get_selection_to_column")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(0, ":default_value"("0"))
	#if gdscript @:argMeta(0, ":noNullPad"("0")) #end
	public function get_selection_to_column(@:meta("int32") @:default_value("0") #if gdscript @:noNullPad("0") #end caret_index:Int = 0):Int;
	/**
		Returns [code]true[/code] if the caret of the selection is after the selection origin. This can be used to determine the direction of the selection.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1051549951)
	@:hash_compatibility(null)
	@:nativeName("is_caret_after_selection_origin")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(0, ":default_value"("0"))
	#if gdscript @:argMeta(0, ":noNullPad"("0")) #end
	public function is_caret_after_selection_origin(@:meta("int32") @:default_value("0") #if gdscript @:noNullPad("0") #end caret_index:Int = 0):Bool;
	/**
		Deselects the current selection.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1025054187)
	@:hash_compatibility(null)
	@:nativeName("deselect")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(0, ":default_value"("-1"))
	#if gdscript @:argMeta(0, ":noNullPad"("-1")) #end
	public function deselect(@:meta("int32") @:default_value("-1") #if gdscript @:noNullPad("-1") #end caret_index:Int = -1):Void;
	/**
		Deletes the selected text.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1025054187)
	@:hash_compatibility(null)
	@:nativeName("delete_selection")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(0, ":default_value"("-1"))
	#if gdscript @:argMeta(0, ":noNullPad"("-1")) #end
	public function delete_selection(@:meta("int32") @:default_value("-1") #if gdscript @:noNullPad("-1") #end caret_index:Int = -1):Void;
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2525115309.)
	@:hash_compatibility(null)
	@:nativeName("set_line_wrapping_mode")
	public function set_line_wrapping_mode(mode:godot.TextEdit_LineWrappingMode):Void;
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3562716114.)
	@:hash_compatibility(null)
	@:nativeName("get_line_wrapping_mode")
	public function get_line_wrapping_mode():godot.TextEdit_LineWrappingMode;
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3289138044.)
	@:hash_compatibility(null)
	@:nativeName("set_autowrap_mode")
	public function set_autowrap_mode(autowrap_mode:godot.TextServer_AutowrapMode):Void;
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1549071663)
	@:hash_compatibility(null)
	@:nativeName("get_autowrap_mode")
	public function get_autowrap_mode():godot.TextServer_AutowrapMode;
	/**
		Returns if the given line is wrapped.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1116898809)
	@:hash_compatibility(null)
	@:nativeName("is_line_wrapped")
	@:argMeta(0, ":meta"("int32"))
	public function is_line_wrapped(@:meta("int32") line:Int):Bool;
	/**
		Returns the number of times the given line is wrapped.
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(923996154)
	@:hash_compatibility(null)
	@:nativeName("get_line_wrap_count")
	@:argMeta(0, ":meta"("int32"))
	public function get_line_wrap_count(@:meta("int32") line:Int):Int;
	/**
		Returns the wrap index of the given column on the given line. This ranges from [code]0[/code] to [method get_line_wrap_count].
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3175239445.)
	@:hash_compatibility(null)
	@:nativeName("get_line_wrap_index_at_column")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	public function get_line_wrap_index_at_column(@:meta("int32") line:Int, @:meta("int32") column:Int):Int;
	/**
		Returns an array of [String]s representing each wrapped index.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(647634434)
	@:hash_compatibility(null)
	@:nativeName("get_line_wrapped_text")
	@:argMeta(0, ":meta"("int32"))
	public function get_line_wrapped_text(@:meta("int32") line:Int):godot.PackedStringArray;
#if use_properties
	public extern inline function set_scroll_smooth(v: Bool): Bool {
		set_scroll_smooth_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_smooth_scroll_enabled")
	@:native("set_scroll_smooth")
	public function set_scroll_smooth_impl(enable:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_smooth_scroll_enabled")
	@:native("set_smooth_scroll_enabled")
	public function set_scroll_smooth(enable:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_smooth_scroll_enabled")
	@:native("is_smooth_scroll_enabled")
	public function get_scroll_smooth():Bool;
	/**
		Returns the [VScrollBar] of the [TextEdit].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3226026593.)
	@:hash_compatibility(null)
	@:nativeName("get_v_scroll_bar")
	public function get_v_scroll_bar():godot.VScrollBar;
	/**
		Returns the [HScrollBar] used by [TextEdit].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3774687988.)
	@:hash_compatibility(null)
	@:nativeName("get_h_scroll_bar")
	public function get_h_scroll_bar():godot.HScrollBar;
#if use_properties
	public extern inline function set_scroll_vertical(v: Float): Float {
		set_scroll_vertical_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_v_scroll")
	@:native("set_scroll_vertical")
	@:argMeta(0, ":meta"("double"))
	public function set_scroll_vertical_impl(@:meta("double") value:Float):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_v_scroll")
	@:native("set_v_scroll")
	@:argMeta(0, ":meta"("double"))
	public function set_scroll_vertical(@:meta("double") value:Float):Void;

#end
	@:return_value_meta("double")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1740695150)
	@:hash_compatibility(null)
	@:nativeName("get_v_scroll")
	@:native("get_v_scroll")
	public function get_scroll_vertical():Float;
#if use_properties
	public extern inline function set_scroll_horizontal(v: Int): Int {
		set_scroll_horizontal_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_h_scroll")
	@:native("set_scroll_horizontal")
	@:argMeta(0, ":meta"("int32"))
	public function set_scroll_horizontal_impl(@:meta("int32") value:Int):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_h_scroll")
	@:native("set_h_scroll")
	@:argMeta(0, ":meta"("int32"))
	public function set_scroll_horizontal(@:meta("int32") value:Int):Void;

#end
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_h_scroll")
	@:native("get_h_scroll")
	public function get_scroll_horizontal():Int;
#if use_properties
	public extern inline function set_scroll_past_end_of_file(v: Bool): Bool {
		set_scroll_past_end_of_file_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_scroll_past_end_of_file_enabled")
	@:native("set_scroll_past_end_of_file")
	public function set_scroll_past_end_of_file_impl(enable:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_scroll_past_end_of_file_enabled")
	@:native("set_scroll_past_end_of_file_enabled")
	public function set_scroll_past_end_of_file(enable:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_scroll_past_end_of_file_enabled")
	@:native("is_scroll_past_end_of_file_enabled")
	public function get_scroll_past_end_of_file():Bool;
#if use_properties
	public extern inline function set_scroll_v_scroll_speed(v: Float): Float {
		set_scroll_v_scroll_speed_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_v_scroll_speed")
	@:native("set_scroll_v_scroll_speed")
	@:argMeta(0, ":meta"("float"))
	public function set_scroll_v_scroll_speed_impl(@:meta("float") speed:Float):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_v_scroll_speed")
	@:native("set_v_scroll_speed")
	@:argMeta(0, ":meta"("float"))
	public function set_scroll_v_scroll_speed(@:meta("float") speed:Float):Void;

#end
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1740695150)
	@:hash_compatibility(null)
	@:nativeName("get_v_scroll_speed")
	@:native("get_v_scroll_speed")
	public function get_scroll_v_scroll_speed():Float;
#if use_properties
	public extern inline function set_scroll_fit_content_height(v: Bool): Bool {
		set_scroll_fit_content_height_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_fit_content_height_enabled")
	@:native("set_scroll_fit_content_height")
	public function set_scroll_fit_content_height_impl(enabled:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_fit_content_height_enabled")
	@:native("set_fit_content_height_enabled")
	public function set_scroll_fit_content_height(enabled:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_fit_content_height_enabled")
	@:native("is_fit_content_height_enabled")
	public function get_scroll_fit_content_height():Bool;
#if use_properties
	public extern inline function set_scroll_fit_content_width(v: Bool): Bool {
		set_scroll_fit_content_width_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_fit_content_width_enabled")
	@:native("set_scroll_fit_content_width")
	public function set_scroll_fit_content_width_impl(enabled:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_fit_content_width_enabled")
	@:native("set_fit_content_width_enabled")
	public function set_scroll_fit_content_width(enabled:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_fit_content_width_enabled")
	@:native("is_fit_content_width_enabled")
	public function get_scroll_fit_content_width():Bool;
	/**
		Returns the scroll position for [param wrap_index] of [param line].
	**/
	@:return_value_meta("double")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3929084198.)
	@:hash_compatibility([3274652423.])
	@:nativeName("get_scroll_pos_for_line")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	@:argMeta(1, ":default_value"("0"))
	#if gdscript @:argMeta(1, ":noNullPad"("0")) #end
	public function get_scroll_pos_for_line(@:meta("int32") line:Int, @:meta("int32") @:default_value("0") #if gdscript @:noNullPad("0") #end wrap_index:Int = 0):Float;
	/**
		Positions the [param wrap_index] of [param line] at the top of the viewport.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2230941749.)
	@:hash_compatibility([3023605688.])
	@:nativeName("set_line_as_first_visible")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	@:argMeta(1, ":default_value"("0"))
	#if gdscript @:argMeta(1, ":noNullPad"("0")) #end
	public function set_line_as_first_visible(@:meta("int32") line:Int, @:meta("int32") @:default_value("0") #if gdscript @:noNullPad("0") #end wrap_index:Int = 0):Void;
	/**
		Returns the first visible line.
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_first_visible_line")
	public function get_first_visible_line():Int;
	/**
		Returns [code]true[/code] if the given line is within the scope of the scrollable area of the viewport.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1116898809)
	@:hash_compatibility(null)
	@:nativeName("is_line_in_viewport")
	@:argMeta(0, ":meta"("int32"))
	public function is_line_in_viewport(@:meta("int32") line:Int):Bool;
	/**
		Positions the [param wrap_index] of [param line] at the center of the viewport.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2230941749.)
	@:hash_compatibility([3023605688.])
	@:nativeName("set_line_as_center_visible")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	@:argMeta(1, ":default_value"("0"))
	#if gdscript @:argMeta(1, ":noNullPad"("0")) #end
	public function set_line_as_center_visible(@:meta("int32") line:Int, @:meta("int32") @:default_value("0") #if gdscript @:noNullPad("0") #end wrap_index:Int = 0):Void;
	/**
		Positions the [param wrap_index] of [param line] at the bottom of the viewport.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2230941749.)
	@:hash_compatibility([3023605688.])
	@:nativeName("set_line_as_last_visible")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	@:argMeta(1, ":default_value"("0"))
	#if gdscript @:argMeta(1, ":noNullPad"("0")) #end
	public function set_line_as_last_visible(@:meta("int32") line:Int, @:meta("int32") @:default_value("0") #if gdscript @:noNullPad("0") #end wrap_index:Int = 0):Void;
	/**
		Returns the last visible line. Use [method get_last_full_visible_line_wrap_index] for the wrap index.
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_last_full_visible_line")
	public function get_last_full_visible_line():Int;
	/**
		Returns the last visible wrap index of the last visible line.
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_last_full_visible_line_wrap_index")
	public function get_last_full_visible_line_wrap_index():Int;
	/**
		Returns the number of lines that can visually fit, rounded down, based on this control's height.
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_visible_line_count")
	public function get_visible_line_count():Int;
	/**
		Returns the total number of lines between [param from_line] and [param to_line] (inclusive) in the text. This includes wrapped lines and excludes folded lines. If the range covers all lines it is equivalent to [method get_total_visible_line_count].
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3175239445.)
	@:hash_compatibility(null)
	@:nativeName("get_visible_line_count_in_range")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	public function get_visible_line_count_in_range(@:meta("int32") from_line:Int, @:meta("int32") to_line:Int):Int;
	/**
		Returns the total number of lines in the text. This includes wrapped lines and excludes folded lines. If [member wrap_mode] is set to [constant LINE_WRAPPING_NONE] and no lines are folded (see [method CodeEdit.is_line_folded]) then this is equivalent to [method get_line_count]. See [method get_visible_line_count_in_range] for a limited range of lines.
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_total_visible_line_count")
	public function get_total_visible_line_count():Int;
	/**
		Adjust the viewport so the caret is visible.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1995695955)
	@:hash_compatibility(null)
	@:nativeName("adjust_viewport_to_caret")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(0, ":default_value"("0"))
	#if gdscript @:argMeta(0, ":noNullPad"("0")) #end
	public function adjust_viewport_to_caret(@:meta("int32") @:default_value("0") #if gdscript @:noNullPad("0") #end caret_index:Int = 0):Void;
	/**
		Centers the viewport on the line the editing caret is at. This also resets the [member scroll_horizontal] value to [code]0[/code].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1995695955)
	@:hash_compatibility(null)
	@:nativeName("center_viewport_to_caret")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(0, ":default_value"("0"))
	#if gdscript @:argMeta(0, ":noNullPad"("0")) #end
	public function center_viewport_to_caret(@:meta("int32") @:default_value("0") #if gdscript @:noNullPad("0") #end caret_index:Int = 0):Void;
#if use_properties
	public extern inline function set_minimap_draw(v: Bool): Bool {
		set_minimap_draw_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_draw_minimap")
	@:native("set_minimap_draw")
	public function set_minimap_draw_impl(enabled:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_draw_minimap")
	@:native("set_draw_minimap")
	public function set_minimap_draw(enabled:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_drawing_minimap")
	@:native("is_drawing_minimap")
	public function get_minimap_draw():Bool;
#if use_properties
	public extern inline function set_minimap_width(v: Int): Int {
		set_minimap_width_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_minimap_width")
	@:native("set_minimap_width")
	@:argMeta(0, ":meta"("int32"))
	public function set_minimap_width_impl(@:meta("int32") width:Int):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_minimap_width")
	@:argMeta(0, ":meta"("int32"))
	public function set_minimap_width(@:meta("int32") width:Int):Void;

#end
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_minimap_width")
	public function get_minimap_width():Int;
	/**
		Returns the number of lines that may be drawn on the minimap.
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_minimap_visible_lines")
	public function get_minimap_visible_lines():Int;
	/**
		Register a new gutter to this [TextEdit]. Use [param at] to have a specific gutter order. A value of [code]-1[/code] appends the gutter to the right.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1025054187)
	@:hash_compatibility(null)
	@:nativeName("add_gutter")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(0, ":default_value"("-1"))
	#if gdscript @:argMeta(0, ":noNullPad"("-1")) #end
	public function add_gutter(@:meta("int32") @:default_value("-1") #if gdscript @:noNullPad("-1") #end at:Int = -1):Void;
	/**
		Removes the gutter at the given index.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("remove_gutter")
	@:argMeta(0, ":meta"("int32"))
	public function remove_gutter(@:meta("int32") gutter:Int):Void;
	/**
		Returns the number of gutters registered.
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_gutter_count")
	public function get_gutter_count():Int;
	/**
		Sets the name of the gutter at the given index.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(501894301)
	@:hash_compatibility(null)
	@:nativeName("set_gutter_name")
	@:argMeta(0, ":meta"("int32"))
	public function set_gutter_name(@:meta("int32") gutter:Int, name:String):Void;
	/**
		Returns the name of the gutter at the given index.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(844755477)
	@:hash_compatibility(null)
	@:nativeName("get_gutter_name")
	@:argMeta(0, ":meta"("int32"))
	public function get_gutter_name(@:meta("int32") gutter:Int):String;
	/**
		Sets the type of gutter at the given index. Gutters can contain icons, text, or custom visuals.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1088959071)
	@:hash_compatibility(null)
	@:nativeName("set_gutter_type")
	@:argMeta(0, ":meta"("int32"))
	public function set_gutter_type(@:meta("int32") gutter:Int, type:godot.TextEdit_GutterType):Void;
	/**
		Returns the type of the gutter at the given index. Gutters can contain icons, text, or custom visuals.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1159699127)
	@:hash_compatibility(null)
	@:nativeName("get_gutter_type")
	@:argMeta(0, ":meta"("int32"))
	public function get_gutter_type(@:meta("int32") gutter:Int):godot.TextEdit_GutterType;
	/**
		Set the width of the gutter at the given index.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3937882851.)
	@:hash_compatibility(null)
	@:nativeName("set_gutter_width")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	public function set_gutter_width(@:meta("int32") gutter:Int, @:meta("int32") width:Int):Void;
	/**
		Returns the width of the gutter at the given index.
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(923996154)
	@:hash_compatibility(null)
	@:nativeName("get_gutter_width")
	@:argMeta(0, ":meta"("int32"))
	public function get_gutter_width(@:meta("int32") gutter:Int):Int;
	/**
		If [code]true[/code], the gutter at the given index is drawn. The gutter type ([method set_gutter_type]) determines how it is drawn. See [method is_gutter_drawn].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(300928843)
	@:hash_compatibility(null)
	@:nativeName("set_gutter_draw")
	@:argMeta(0, ":meta"("int32"))
	public function set_gutter_draw(@:meta("int32") gutter:Int, draw:Bool):Void;
	/**
		Returns [code]true[/code] if the gutter at the given index is currently drawn. See [method set_gutter_draw].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1116898809)
	@:hash_compatibility(null)
	@:nativeName("is_gutter_drawn")
	@:argMeta(0, ":meta"("int32"))
	public function is_gutter_drawn(@:meta("int32") gutter:Int):Bool;
	/**
		If [code]true[/code], the mouse cursor will change to a pointing hand ([constant Control.CURSOR_POINTING_HAND]) when hovering over the gutter at the given index. See [method is_gutter_clickable] and [method set_line_gutter_clickable].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(300928843)
	@:hash_compatibility(null)
	@:nativeName("set_gutter_clickable")
	@:argMeta(0, ":meta"("int32"))
	public function set_gutter_clickable(@:meta("int32") gutter:Int, clickable:Bool):Void;
	/**
		Returns [code]true[/code] if the gutter at the given index is clickable. See [method set_gutter_clickable].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1116898809)
	@:hash_compatibility(null)
	@:nativeName("is_gutter_clickable")
	@:argMeta(0, ":meta"("int32"))
	public function is_gutter_clickable(@:meta("int32") gutter:Int):Bool;
	/**
		If [code]true[/code], the line data of the gutter at the given index can be overridden when using [method merge_gutters]. See [method is_gutter_overwritable].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(300928843)
	@:hash_compatibility(null)
	@:nativeName("set_gutter_overwritable")
	@:argMeta(0, ":meta"("int32"))
	public function set_gutter_overwritable(@:meta("int32") gutter:Int, overwritable:Bool):Void;
	/**
		Returns [code]true[/code] if the gutter at the given index is overwritable. See [method set_gutter_overwritable].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1116898809)
	@:hash_compatibility(null)
	@:nativeName("is_gutter_overwritable")
	@:argMeta(0, ":meta"("int32"))
	public function is_gutter_overwritable(@:meta("int32") gutter:Int):Bool;
	/**
		Merge the gutters from [param from_line] into [param to_line]. Only overwritable gutters will be copied. See [method set_gutter_overwritable].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3937882851.)
	@:hash_compatibility(null)
	@:nativeName("merge_gutters")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	public function merge_gutters(@:meta("int32") from_line:Int, @:meta("int32") to_line:Int):Void;
	/**
		Set a custom draw callback for the gutter at the given index. [param draw_callback] must take the following arguments: A line index [int], a gutter index [int], and an area [Rect2]. This callback only works when the gutter type is [constant GUTTER_TYPE_CUSTOM] (see [method set_gutter_type]).
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(957362965)
	@:hash_compatibility(null)
	@:nativeName("set_gutter_custom_draw")
	@:argMeta(0, ":meta"("int32"))
	public function set_gutter_custom_draw(@:meta("int32") column:Int, draw_callback:godot.Callable):Void;
	/**
		Returns the total width of all gutters and internal padding.
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_total_gutter_width")
	public function get_total_gutter_width():Int;
	/**
		Sets the metadata for [param gutter] on [param line] to [param metadata].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2060538656)
	@:hash_compatibility(null)
	@:nativeName("set_line_gutter_metadata")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	public function set_line_gutter_metadata(@:meta("int32") line:Int, @:meta("int32") gutter:Int, metadata:Dynamic):Void;
	/**
		Returns the metadata currently in [param gutter] at [param line].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(678354945)
	@:hash_compatibility(null)
	@:nativeName("get_line_gutter_metadata")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	public function get_line_gutter_metadata(@:meta("int32") line:Int, @:meta("int32") gutter:Int):Dynamic;
	/**
		Sets the text for [param gutter] on [param line] to [param text]. This only works when the gutter type is [constant GUTTER_TYPE_STRING] (see [method set_gutter_type]).
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2285447957.)
	@:hash_compatibility(null)
	@:nativeName("set_line_gutter_text")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	public function set_line_gutter_text(@:meta("int32") line:Int, @:meta("int32") gutter:Int, text:String):Void;
	/**
		Returns the text currently in [param gutter] at [param line]. This only works when the gutter type is [constant GUTTER_TYPE_STRING] (see [method set_gutter_type]).
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1391810591)
	@:hash_compatibility(null)
	@:nativeName("get_line_gutter_text")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	public function get_line_gutter_text(@:meta("int32") line:Int, @:meta("int32") gutter:Int):String;
	/**
		Sets the icon for [param gutter] on [param line] to [param icon]. This only works when the gutter type is [constant GUTTER_TYPE_ICON] (see [method set_gutter_type]).
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(176101966)
	@:hash_compatibility(null)
	@:nativeName("set_line_gutter_icon")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	public function set_line_gutter_icon(@:meta("int32") line:Int, @:meta("int32") gutter:Int, icon:godot.Texture2D):Void;
	/**
		Returns the icon currently in [param gutter] at [param line]. This only works when the gutter type is [constant GUTTER_TYPE_ICON] (see [method set_gutter_type]).
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2584904275.)
	@:hash_compatibility(null)
	@:nativeName("get_line_gutter_icon")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	public function get_line_gutter_icon(@:meta("int32") line:Int, @:meta("int32") gutter:Int):godot.Texture2D;
	/**
		Sets the color for [param gutter] on [param line] to [param color].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3733378741.)
	@:hash_compatibility(null)
	@:nativeName("set_line_gutter_item_color")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	public function set_line_gutter_item_color(@:meta("int32") line:Int, @:meta("int32") gutter:Int, color:godot.Color):Void;
	/**
		Returns the color currently in [param gutter] at [param line].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2165839948.)
	@:hash_compatibility(null)
	@:nativeName("get_line_gutter_item_color")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	public function get_line_gutter_item_color(@:meta("int32") line:Int, @:meta("int32") gutter:Int):godot.Color;
	/**
		If [param clickable] is [code]true[/code], makes the [param gutter] on the given [param line] clickable. This is like [method set_gutter_clickable], but for a single line. If [method is_gutter_clickable] is [code]true[/code], this will not have any effect. See [method is_line_gutter_clickable] and [signal gutter_clicked].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1383440665)
	@:hash_compatibility(null)
	@:nativeName("set_line_gutter_clickable")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	public function set_line_gutter_clickable(@:meta("int32") line:Int, @:meta("int32") gutter:Int, clickable:Bool):Void;
	/**
		Returns [code]true[/code] if the gutter at the given index on the given line is clickable. See [method set_line_gutter_clickable].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2522259332.)
	@:hash_compatibility(null)
	@:nativeName("is_line_gutter_clickable")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	public function is_line_gutter_clickable(@:meta("int32") line:Int, @:meta("int32") gutter:Int):Bool;
	/**
		Sets the custom background color of the given line. If transparent, this color is applied on top of the default background color (See [theme_item background_color]). If set to [code]Color(0, 0, 0, 0)[/code], no additional color is applied.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2878471219.)
	@:hash_compatibility(null)
	@:nativeName("set_line_background_color")
	@:argMeta(0, ":meta"("int32"))
	public function set_line_background_color(@:meta("int32") line:Int, color:godot.Color):Void;
	/**
		Returns the custom background color of the given line. If no color is set, returns [code]Color(0, 0, 0, 0)[/code].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3457211756.)
	@:hash_compatibility(null)
	@:nativeName("get_line_background_color")
	@:argMeta(0, ":meta"("int32"))
	public function get_line_background_color(@:meta("int32") line:Int):godot.Color;
#if use_properties
	public extern inline function set_syntax_highlighter(v: godot.SyntaxHighlighter): godot.SyntaxHighlighter {
		set_syntax_highlighter_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2765644541.)
	@:hash_compatibility(null)
	@:nativeName("set_syntax_highlighter")
	@:native("set_syntax_highlighter")
	public function set_syntax_highlighter_impl(syntax_highlighter:godot.SyntaxHighlighter):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2765644541.)
	@:hash_compatibility(null)
	@:nativeName("set_syntax_highlighter")
	public function set_syntax_highlighter(syntax_highlighter:godot.SyntaxHighlighter):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2721131626.)
	@:hash_compatibility(null)
	@:nativeName("get_syntax_highlighter")
	public function get_syntax_highlighter():godot.SyntaxHighlighter;
#if use_properties
	public extern inline function set_highlight_current_line(v: Bool): Bool {
		set_highlight_current_line_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_highlight_current_line")
	@:native("set_highlight_current_line")
	public function set_highlight_current_line_impl(enabled:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_highlight_current_line")
	public function set_highlight_current_line(enabled:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_highlight_current_line_enabled")
	@:native("is_highlight_current_line_enabled")
	public function get_highlight_current_line():Bool;
#if use_properties
	public extern inline function set_highlight_all_occurrences(v: Bool): Bool {
		set_highlight_all_occurrences_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_highlight_all_occurrences")
	@:native("set_highlight_all_occurrences")
	public function set_highlight_all_occurrences_impl(enabled:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_highlight_all_occurrences")
	public function set_highlight_all_occurrences(enabled:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_highlight_all_occurrences_enabled")
	@:native("is_highlight_all_occurrences_enabled")
	public function get_highlight_all_occurrences():Bool;
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("get_draw_control_chars")
	public function get_draw_control_chars():Bool;
#if use_properties
	public extern inline function set_draw_control_chars(v: Bool): Bool {
		set_draw_control_chars_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_draw_control_chars")
	@:native("set_draw_control_chars")
	public function set_draw_control_chars_impl(enabled:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_draw_control_chars")
	public function set_draw_control_chars(enabled:Bool):Void;

#end
#if use_properties
	public extern inline function set_draw_tabs(v: Bool): Bool {
		set_draw_tabs_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_draw_tabs")
	@:native("set_draw_tabs")
	public function set_draw_tabs_impl(enabled:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_draw_tabs")
	public function set_draw_tabs(enabled:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_drawing_tabs")
	@:native("is_drawing_tabs")
	public function get_draw_tabs():Bool;
#if use_properties
	public extern inline function set_draw_spaces(v: Bool): Bool {
		set_draw_spaces_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_draw_spaces")
	@:native("set_draw_spaces")
	public function set_draw_spaces_impl(enabled:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_draw_spaces")
	public function set_draw_spaces(enabled:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_drawing_spaces")
	@:native("is_drawing_spaces")
	public function get_draw_spaces():Bool;
	/**
		Returns the [PopupMenu] of this [TextEdit]. By default, this menu is displayed when right-clicking on the [TextEdit].
		You can add custom menu items or remove standard ones. Make sure your IDs don't conflict with the standard ones (see [enum MenuItems]). For example:
		[codeblocks]
		[gdscript]
		func _ready():
			var menu = get_menu()
			# Remove all items after "Redo".
			menu.item_count = menu.get_item_index(MENU_REDO) + 1
			# Add custom items.
			menu.add_separator()
			menu.add_item("Insert Date", MENU_MAX + 1)
			# Connect callback.
			menu.id_pressed.connect(_on_item_pressed)
		
		func _on_item_pressed(id):
			if id == MENU_MAX + 1:
				insert_text_at_caret(Time.get_date_string_from_system())
		[/gdscript]
		[csharp]
		public override void _Ready()
		{
			var menu = GetMenu();
			// Remove all items after "Redo".
			menu.ItemCount = menu.GetItemIndex(TextEdit.MenuItems.Redo) + 1;
			// Add custom items.
			menu.AddSeparator();
			menu.AddItem("Insert Date", TextEdit.MenuItems.Max + 1);
			// Add event handler.
			menu.IdPressed += OnItemPressed;
		}
		
		public void OnItemPressed(int id)
		{
			if (id == TextEdit.MenuItems.Max + 1)
			{
				InsertTextAtCaret(Time.GetDateStringFromSystem());
			}
		}
		[/csharp]
		[/codeblocks]
		[b]Warning:[/b] This is a required internal node, removing and freeing it may cause a crash. If you wish to hide it or any of its children, use their [member Window.visible] property.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(229722558)
	@:hash_compatibility(null)
	@:nativeName("get_menu")
	public function get_menu():godot.PopupMenu;
	/**
		Returns [code]true[/code] if the menu is visible. Use this instead of [code]get_menu().visible[/code] to improve performance (so the creation of the menu is avoided). See [method get_menu].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_menu_visible")
	public function is_menu_visible():Bool;
	/**
		Executes a given action as defined in the [enum MenuItems] enum.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("menu_option")
	@:argMeta(0, ":meta"("int32"))
	public function menu_option(@:meta("int32") option:Int):Void;
	/**
		This method does nothing.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1770277138)
	@:hash_compatibility(null)
	@:nativeName("adjust_carets_after_edit")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	@:argMeta(2, ":meta"("int32"))
	@:argMeta(3, ":meta"("int32"))
	@:argMeta(4, ":meta"("int32"))
	public function adjust_carets_after_edit(@:meta("int32") caret:Int, @:meta("int32") from_line:Int, @:meta("int32") from_col:Int, @:meta("int32") to_line:Int, @:meta("int32") to_col:Int):Void;
	/**
		Returns a list of caret indexes in their edit order, this done from bottom to top. Edit order refers to the way actions such as [method insert_text_at_caret] are applied.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(969006518)
	@:hash_compatibility(null)
	@:nativeName("get_caret_index_edit_order")
	public function get_caret_index_edit_order():godot.PackedInt32Array;
	/**
		Returns the original start line of the selection.
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1591665591)
	@:hash_compatibility(null)
	@:nativeName("get_selection_line")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(0, ":default_value"("0"))
	#if gdscript @:argMeta(0, ":noNullPad"("0")) #end
	public function get_selection_line(@:meta("int32") @:default_value("0") #if gdscript @:noNullPad("0") #end caret_index:Int = 0):Int;
	/**
		Returns the original start column of the selection.
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1591665591)
	@:hash_compatibility(null)
	@:nativeName("get_selection_column")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(0, ":default_value"("0"))
	#if gdscript @:argMeta(0, ":noNullPad"("0")) #end
	public function get_selection_column(@:meta("int32") @:default_value("0") #if gdscript @:noNullPad("0") #end caret_index:Int = 0):Int;
	/**
		Emitted when [method clear] is called or [member text] is set.
	**/
	@:signal
	@:nativeName("text_set")
	public var text_set : godot.Signal;
	/**
		Emitted when the text changes.
	**/
	@:signal
	@:nativeName("text_changed")
	public var text_changed : godot.Signal;
	/**
		Signal arguments: (from_line: int, to_line: int)
		
		Emitted immediately when the text changes.
		When text is added [param from_line] will be less than [param to_line]. On a remove [param to_line] will be less than [param from_line].
	**/
	@:signal
	@:nativeName("lines_edited_from")
	@:signal_arg(0, "from_line", "int")
	@:signal_arg(1, "to_line", "int")
	public var lines_edited_from : godot.Signal;
	/**
		Emitted when any caret changes position.
	**/
	@:signal
	@:nativeName("caret_changed")
	public var caret_changed : godot.Signal;
	/**
		Signal arguments: (line: int, gutter: int)
		
		Emitted when a gutter is clicked.
	**/
	@:signal
	@:nativeName("gutter_clicked")
	@:signal_arg(0, "line", "int")
	@:signal_arg(1, "gutter", "int")
	public var gutter_clicked : godot.Signal;
	/**
		Emitted when a gutter is added.
	**/
	@:signal
	@:nativeName("gutter_added")
	public var gutter_added : godot.Signal;
	/**
		Emitted when a gutter is removed.
	**/
	@:signal
	@:nativeName("gutter_removed")
	public var gutter_removed : godot.Signal;
}