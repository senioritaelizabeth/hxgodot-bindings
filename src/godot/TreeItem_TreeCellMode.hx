/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("TreeItem.TreeCellMode") #end @:is_bitfield(false) extern enum TreeItem_TreeCellMode {
	/**
		Cell shows a string label, optionally with an icon. When editable, the text can be edited using a [LineEdit], or a [TextEdit] popup if [method set_edit_multiline] is used.
	**/
	CELL_MODE_STRING();
	/**
		Cell shows a checkbox, optionally with text and an icon. The checkbox can be pressed, released, or indeterminate (via [method set_indeterminate]). The checkbox can't be clicked unless the cell is editable.
	**/
	CELL_MODE_CHECK();
	/**
		Cell shows a numeric range. When editable, it can be edited using a range slider. Use [method set_range] to set the value and [method set_range_config] to configure the range.
		This cell can also be used in a text dropdown mode when you assign a text with [method set_text]. Separate options with a comma, e.g. [code]"Option1,Option2,Option3"[/code].
	**/
	CELL_MODE_RANGE();
	/**
		Cell shows an icon. It can't be edited nor display text. The icon is always centered within the cell.
	**/
	CELL_MODE_ICON();
	/**
		Cell shows as a clickable button. It will display an arrow similar to [OptionButton], but doesn't feature a dropdown (for that you can use [constant CELL_MODE_RANGE]). Clicking the button emits the [signal Tree.item_edited] signal. The button is flat by default, you can use [method set_custom_as_button] to display it with a [StyleBox].
		This mode also supports custom drawing using [method set_custom_draw_callback].
	**/
	CELL_MODE_CUSTOM();
}