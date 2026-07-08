/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	A single item of a [Tree] control. It can contain other [TreeItem]s as children, which allows it to create a hierarchy. It can also contain text and buttons. [TreeItem] is not a [Node], it is internal to the [Tree].
	To create a [TreeItem], use [method Tree.create_item] or [method TreeItem.create_child]. To remove a [TreeItem], use [method Object.free].
	[b]Note:[/b] The ID values used for buttons are 32-bit, unlike [int] which is always 64-bit. They go from [code]-2147483648[/code] to [code]2147483647[/code].
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(false) @:is_instantiable(false) @:api_type("core") @:is_resource(false) @:is_node(false) extern class TreeItem extends godot.Object {
	public function new();
#if use_properties
	/**
		If [code]true[/code], the TreeItem is collapsed.
	**/
	@:index(null)
	@:getter("is_collapsed")
	@:setter("set_collapsed")
	public var collapsed(get, set) : Bool;
#else

	/**
		If [code]true[/code], the TreeItem is collapsed.
	**/
	@:index(null)
	@:getter("is_collapsed")
	@:setter("set_collapsed")
	public var collapsed : Bool;
#end
#if use_properties
	/**
		If [code]true[/code], the [TreeItem] is visible (default).
		Note that if a [TreeItem] is set to not be visible, none of its children will be visible either.
	**/
	@:index(null)
	@:getter("is_visible")
	@:setter("set_visible")
	public var visible(get, set) : Bool;
#else

	/**
		If [code]true[/code], the [TreeItem] is visible (default).
		Note that if a [TreeItem] is set to not be visible, none of its children will be visible either.
	**/
	@:index(null)
	@:getter("is_visible")
	@:setter("set_visible")
	public var visible : Bool;
#end
#if use_properties
	/**
		If [code]true[/code], folding is disabled for this TreeItem.
	**/
	@:index(null)
	@:getter("is_folding_disabled")
	@:setter("set_disable_folding")
	public var disable_folding(get, set) : Bool;
#else

	/**
		If [code]true[/code], folding is disabled for this TreeItem.
	**/
	@:index(null)
	@:getter("is_folding_disabled")
	@:setter("set_disable_folding")
	public var disable_folding : Bool;
#end
#if use_properties
	/**
		The custom minimum height.
	**/
	@:index(null)
	@:getter("get_custom_minimum_height")
	@:setter("set_custom_minimum_height")
	public var custom_minimum_height(get, set) : Int;
#else

	/**
		The custom minimum height.
	**/
	@:index(null)
	@:getter("get_custom_minimum_height")
	@:setter("set_custom_minimum_height")
	public var custom_minimum_height : Int;
#end
	/**
		Sets the given column's cell mode to [param mode]. This determines how the cell is displayed and edited.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(289920701)
	@:hash_compatibility(null)
	@:nativeName("set_cell_mode")
	@:argMeta(0, ":meta"("int32"))
	public function set_cell_mode(@:meta("int32") column:Int, mode:godot.TreeItem_TreeCellMode):Void;
	/**
		Returns the column's cell mode.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3406114978.)
	@:hash_compatibility(null)
	@:nativeName("get_cell_mode")
	@:argMeta(0, ":meta"("int32"))
	public function get_cell_mode(@:meta("int32") column:Int):godot.TreeItem_TreeCellMode;
	/**
		Sets the given column's auto translate mode to [param mode].
		All columns use [constant Node.AUTO_TRANSLATE_MODE_INHERIT] by default, which uses the same auto translate mode as the [Tree] itself.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(287402019)
	@:hash_compatibility(null)
	@:nativeName("set_auto_translate_mode")
	@:argMeta(0, ":meta"("int32"))
	public function set_auto_translate_mode(@:meta("int32") column:Int, mode:godot.Node_AutoTranslateMode):Void;
	/**
		Returns the column's auto translate mode.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(906302372)
	@:hash_compatibility(null)
	@:nativeName("get_auto_translate_mode")
	@:argMeta(0, ":meta"("int32"))
	public function get_auto_translate_mode(@:meta("int32") column:Int):godot.Node_AutoTranslateMode;
	/**
		If [param multiline] is [code]true[/code], the given [param column] is multiline editable.
		[b]Note:[/b] This option only affects the type of control ([LineEdit] or [TextEdit]) that appears when editing the column. You can set multiline values with [method set_text] even if the column is not multiline editable.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(300928843)
	@:hash_compatibility(null)
	@:nativeName("set_edit_multiline")
	@:argMeta(0, ":meta"("int32"))
	public function set_edit_multiline(@:meta("int32") column:Int, multiline:Bool):Void;
	/**
		Returns [code]true[/code] if the given [param column] is multiline editable.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1116898809)
	@:hash_compatibility(null)
	@:nativeName("is_edit_multiline")
	@:argMeta(0, ":meta"("int32"))
	public function is_edit_multiline(@:meta("int32") column:Int):Bool;
	/**
		If [param checked] is [code]true[/code], the given [param column] is checked. Clears column's indeterminate status.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(300928843)
	@:hash_compatibility(null)
	@:nativeName("set_checked")
	@:argMeta(0, ":meta"("int32"))
	public function set_checked(@:meta("int32") column:Int, checked:Bool):Void;
	/**
		If [param indeterminate] is [code]true[/code], the given [param column] is marked indeterminate.
		[b]Note:[/b] If set [code]true[/code] from [code]false[/code], then column is cleared of checked status.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(300928843)
	@:hash_compatibility(null)
	@:nativeName("set_indeterminate")
	@:argMeta(0, ":meta"("int32"))
	public function set_indeterminate(@:meta("int32") column:Int, indeterminate:Bool):Void;
	/**
		Returns [code]true[/code] if the given [param column] is checked.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1116898809)
	@:hash_compatibility(null)
	@:nativeName("is_checked")
	@:argMeta(0, ":meta"("int32"))
	public function is_checked(@:meta("int32") column:Int):Bool;
	/**
		Returns [code]true[/code] if the given [param column] is indeterminate.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1116898809)
	@:hash_compatibility(null)
	@:nativeName("is_indeterminate")
	@:argMeta(0, ":meta"("int32"))
	public function is_indeterminate(@:meta("int32") column:Int):Bool;
	/**
		Propagates this item's checked status to its children and parents for the given [param column]. It is possible to process the items affected by this method call by connecting to [signal Tree.check_propagated_to_item]. The order that the items affected will be processed is as follows: the item invoking this method, children of that item, and finally parents of that item. If [param emit_signal] is [code]false[/code], then [signal Tree.check_propagated_to_item] will not be emitted.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(972357352)
	@:hash_compatibility([4023243586.])
	@:nativeName("propagate_check")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":default_value"("true"))
	#if gdscript @:argMeta(1, ":noNullPad"("true")) #end
	public function propagate_check(@:meta("int32") column:Int, @:default_value("true") #if gdscript @:noNullPad("true") #end emit_signal:Bool = true):Void;
	/**
		Sets the given column's text value.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(501894301)
	@:hash_compatibility(null)
	@:nativeName("set_text")
	@:argMeta(0, ":meta"("int32"))
	public function set_text(@:meta("int32") column:Int, text:String):Void;
	/**
		Returns the given column's text.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(844755477)
	@:hash_compatibility(null)
	@:nativeName("get_text")
	@:argMeta(0, ":meta"("int32"))
	public function get_text(@:meta("int32") column:Int):String;
	/**
		Sets the given column's description for assistive apps.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(501894301)
	@:hash_compatibility(null)
	@:nativeName("set_description")
	@:argMeta(0, ":meta"("int32"))
	public function set_description(@:meta("int32") column:Int, description:String):Void;
	/**
		Returns the given column's description for assistive apps.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(844755477)
	@:hash_compatibility(null)
	@:nativeName("get_description")
	@:argMeta(0, ":meta"("int32"))
	public function get_description(@:meta("int32") column:Int):String;
	/**
		Sets item's text base writing direction.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1707680378)
	@:hash_compatibility(null)
	@:nativeName("set_text_direction")
	@:argMeta(0, ":meta"("int32"))
	public function set_text_direction(@:meta("int32") column:Int, direction:godot.Control_TextDirection):Void;
	/**
		Returns item's text base writing direction.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4235602388.)
	@:hash_compatibility(null)
	@:nativeName("get_text_direction")
	@:argMeta(0, ":meta"("int32"))
	public function get_text_direction(@:meta("int32") column:Int):godot.Control_TextDirection;
	/**
		Sets the autowrap mode in the given [param column]. If set to something other than [constant TextServer.AUTOWRAP_OFF], the text gets wrapped inside the cell's bounding rectangle.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3633006561.)
	@:hash_compatibility(null)
	@:nativeName("set_autowrap_mode")
	@:argMeta(0, ":meta"("int32"))
	public function set_autowrap_mode(@:meta("int32") column:Int, autowrap_mode:godot.TextServer_AutowrapMode):Void;
	/**
		Returns the text autowrap mode in the given [param column]. By default it is [constant TextServer.AUTOWRAP_OFF].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2902757236.)
	@:hash_compatibility(null)
	@:nativeName("get_autowrap_mode")
	@:argMeta(0, ":meta"("int32"))
	public function get_autowrap_mode(@:meta("int32") column:Int):godot.TextServer_AutowrapMode;
	/**
		Sets the autowrap trim flags for the given [param column]. These flags control whether leading and trailing spaces are trimmed on wrapped lines. Set to [code]0[/code] to disable all trimming.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2186029660.)
	@:hash_compatibility(null)
	@:nativeName("set_autowrap_trim_flags")
	@:argMeta(0, ":meta"("int32"))
	public function set_autowrap_trim_flags(@:meta("int32") column:Int, flags:godot.TextServer_LineBreakFlag):Void;
	/**
		Returns the autowrap trim flags for the given [param column]. By default, both [constant TextServer.BREAK_TRIM_START_EDGE_SPACES] and [constant TextServer.BREAK_TRIM_END_EDGE_SPACES] are enabled.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3513056523.)
	@:hash_compatibility(null)
	@:nativeName("get_autowrap_trim_flags")
	@:argMeta(0, ":meta"("int32"))
	public function get_autowrap_trim_flags(@:meta("int32") column:Int):godot.TextServer_LineBreakFlag;
	/**
		Sets the clipping behavior when the text exceeds the item's bounding rectangle in the given [param column].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1940772195)
	@:hash_compatibility(null)
	@:nativeName("set_text_overrun_behavior")
	@:argMeta(0, ":meta"("int32"))
	public function set_text_overrun_behavior(@:meta("int32") column:Int, overrun_behavior:godot.TextServer_OverrunBehavior):Void;
	/**
		Returns the clipping behavior when the text exceeds the item's bounding rectangle in the given [param column]. By default it is [constant TextServer.OVERRUN_TRIM_ELLIPSIS].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3782727860.)
	@:hash_compatibility(null)
	@:nativeName("get_text_overrun_behavior")
	@:argMeta(0, ":meta"("int32"))
	public function get_text_overrun_behavior(@:meta("int32") column:Int):godot.TextServer_OverrunBehavior;
	/**
		Set BiDi algorithm override for the structured text. Has effect for cells that display text.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(868756907)
	@:hash_compatibility(null)
	@:nativeName("set_structured_text_bidi_override")
	@:argMeta(0, ":meta"("int32"))
	public function set_structured_text_bidi_override(@:meta("int32") column:Int, parser:godot.TextServer_StructuredTextParser):Void;
	/**
		Returns the BiDi algorithm override set for this cell.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3377823772.)
	@:hash_compatibility(null)
	@:nativeName("get_structured_text_bidi_override")
	@:argMeta(0, ":meta"("int32"))
	public function get_structured_text_bidi_override(@:meta("int32") column:Int):godot.TextServer_StructuredTextParser;
	/**
		Set additional options for BiDi override. Has effect for cells that display text.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(537221740)
	@:hash_compatibility(null)
	@:nativeName("set_structured_text_bidi_override_options")
	@:argMeta(0, ":meta"("int32"))
	public function set_structured_text_bidi_override_options(@:meta("int32") column:Int, args:GodotArray):Void;
	/**
		Returns the additional BiDi options set for this cell.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(663333327)
	@:hash_compatibility(null)
	@:nativeName("get_structured_text_bidi_override_options")
	@:argMeta(0, ":meta"("int32"))
	public function get_structured_text_bidi_override_options(@:meta("int32") column:Int):GodotArray;
	/**
		Sets the language code of the given [param column]'s text to [param language]. This is used for line-breaking and text shaping algorithms. If [param language] is empty, the current locale is used.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(501894301)
	@:hash_compatibility(null)
	@:nativeName("set_language")
	@:argMeta(0, ":meta"("int32"))
	public function set_language(@:meta("int32") column:Int, language:String):Void;
	/**
		Returns item's text language code.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(844755477)
	@:hash_compatibility(null)
	@:nativeName("get_language")
	@:argMeta(0, ":meta"("int32"))
	public function get_language(@:meta("int32") column:Int):String;
	/**
		Sets a string to be shown after a column's value (for example, a unit abbreviation).
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(501894301)
	@:hash_compatibility(null)
	@:nativeName("set_suffix")
	@:argMeta(0, ":meta"("int32"))
	public function set_suffix(@:meta("int32") column:Int, text:String):Void;
	/**
		Gets the suffix string shown after the column value.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(844755477)
	@:hash_compatibility(null)
	@:nativeName("get_suffix")
	@:argMeta(0, ":meta"("int32"))
	public function get_suffix(@:meta("int32") column:Int):String;
	/**
		Sets the given cell's icon [Texture2D]. If the cell is in [constant CELL_MODE_ICON] mode, the icon is displayed in the center of the cell. Otherwise, the icon is displayed before the cell's text. [constant CELL_MODE_RANGE] does not display an icon.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(666127730)
	@:hash_compatibility(null)
	@:nativeName("set_icon")
	@:argMeta(0, ":meta"("int32"))
	public function set_icon(@:meta("int32") column:Int, texture:godot.Texture2D):Void;
	/**
		Returns the given column's icon [Texture2D]. Error if no icon is set.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3536238170.)
	@:hash_compatibility(null)
	@:nativeName("get_icon")
	@:argMeta(0, ":meta"("int32"))
	public function get_icon(@:meta("int32") column:Int):godot.Texture2D;
	/**
		Sets the given cell's icon overlay [Texture2D]. The cell has to be in [constant CELL_MODE_ICON] mode, and icon has to be set. Overlay is drawn on top of icon, in the bottom left corner.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(666127730)
	@:hash_compatibility(null)
	@:nativeName("set_icon_overlay")
	@:argMeta(0, ":meta"("int32"))
	public function set_icon_overlay(@:meta("int32") column:Int, texture:godot.Texture2D):Void;
	/**
		Returns the given column's icon overlay [Texture2D].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3536238170.)
	@:hash_compatibility(null)
	@:nativeName("get_icon_overlay")
	@:argMeta(0, ":meta"("int32"))
	public function get_icon_overlay(@:meta("int32") column:Int):godot.Texture2D;
	/**
		Sets the given column's icon's texture region.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1356297692)
	@:hash_compatibility(null)
	@:nativeName("set_icon_region")
	@:argMeta(0, ":meta"("int32"))
	public function set_icon_region(@:meta("int32") column:Int, region:godot.Rect2):Void;
	/**
		Returns the icon [Texture2D] region as [Rect2].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3327874267.)
	@:hash_compatibility(null)
	@:nativeName("get_icon_region")
	@:argMeta(0, ":meta"("int32"))
	public function get_icon_region(@:meta("int32") column:Int):godot.Rect2;
	/**
		Sets the maximum allowed width of the icon in the given [param column]. This limit is applied on top of the default size of the icon and on top of [theme_item Tree.icon_max_width]. The height is adjusted according to the icon's ratio.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3937882851.)
	@:hash_compatibility(null)
	@:nativeName("set_icon_max_width")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	public function set_icon_max_width(@:meta("int32") column:Int, @:meta("int32") width:Int):Void;
	/**
		Returns the maximum allowed width of the icon in the given [param column].
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(923996154)
	@:hash_compatibility(null)
	@:nativeName("get_icon_max_width")
	@:argMeta(0, ":meta"("int32"))
	public function get_icon_max_width(@:meta("int32") column:Int):Int;
	/**
		Modulates the given column's icon with [param modulate].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2878471219.)
	@:hash_compatibility(null)
	@:nativeName("set_icon_modulate")
	@:argMeta(0, ":meta"("int32"))
	public function set_icon_modulate(@:meta("int32") column:Int, modulate:godot.Color):Void;
	/**
		Returns the [Color] modulating the column's icon.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3457211756.)
	@:hash_compatibility(null)
	@:nativeName("get_icon_modulate")
	@:argMeta(0, ":meta"("int32"))
	public function get_icon_modulate(@:meta("int32") column:Int):godot.Color;
	/**
		Sets the value of a [constant CELL_MODE_RANGE] column.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1602489585)
	@:hash_compatibility(null)
	@:nativeName("set_range")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("double"))
	public function set_range(@:meta("int32") column:Int, @:meta("double") value:Float):Void;
	/**
		Returns the value of a [constant CELL_MODE_RANGE] column.
	**/
	@:return_value_meta("double")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2339986948.)
	@:hash_compatibility(null)
	@:nativeName("get_range")
	@:argMeta(0, ":meta"("int32"))
	public function get_range(@:meta("int32") column:Int):Float;
	/**
		Sets the range of accepted values for a column. The column must be in the [constant CELL_MODE_RANGE] mode.
		If [param expr] is [code]true[/code], the edit mode slider will use an exponential scale as with [member Range.exp_edit].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1547181014)
	@:hash_compatibility(null)
	@:nativeName("set_range_config")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("double"))
	@:argMeta(2, ":meta"("double"))
	@:argMeta(3, ":meta"("double"))
	@:argMeta(4, ":default_value"("false"))
	#if gdscript @:argMeta(4, ":noNullPad"("false")) #end
	public function set_range_config(@:meta("int32") column:Int, @:meta("double") min:Float, @:meta("double") max:Float, @:meta("double") step:Float, @:default_value("false") #if gdscript @:noNullPad("false") #end expr:Bool = false):Void;
	/**
		Returns a dictionary containing the range parameters for a given column. The keys are "min", "max", "step", and "expr".
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3554694381.)
	@:hash_compatibility(null)
	@:nativeName("get_range_config")
	@:argMeta(0, ":meta"("int32"))
	public function get_range_config(@:meta("int32") column:Int):godot.Dictionary;
	/**
		Sets the metadata value for the given column, which can be retrieved later using [method get_metadata]. This can be used, for example, to store a reference to the original data.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2152698145.)
	@:hash_compatibility(null)
	@:nativeName("set_metadata")
	@:argMeta(0, ":meta"("int32"))
	public function set_metadata(@:meta("int32") column:Int, meta:Dynamic):Void;
	/**
		Returns the metadata value that was set for the given column using [method set_metadata].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4227898402.)
	@:hash_compatibility(null)
	@:nativeName("get_metadata")
	@:argMeta(0, ":meta"("int32"))
	public function get_metadata(@:meta("int32") column:Int):Dynamic;
	/**
		Sets the given column's custom draw callback to the [param callback] method on [param object].
		The method named [param callback] should accept two arguments: the [TreeItem] that is drawn and its position and size as a [Rect2].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(272420368)
	@:hash_compatibility(null)
	@:nativeName("set_custom_draw")
	@:argMeta(0, ":meta"("int32"))
	public function set_custom_draw(@:meta("int32") column:Int, object:godot.Object, callback:godot.StringName):Void;
	/**
		Sets the given column's custom draw callback. Use an empty [Callable] ([code skip-lint]Callable()[/code]) to clear the custom callback. The cell has to be in [constant CELL_MODE_CUSTOM] to use this feature.
		The [param callback] should accept two arguments: the [TreeItem] that is drawn and its position and size as a [Rect2].
		To draw custom content over the native style, please use [method Tree.get_custom_drawing_canvas_item].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(957362965)
	@:hash_compatibility(null)
	@:nativeName("set_custom_draw_callback")
	@:argMeta(0, ":meta"("int32"))
	public function set_custom_draw_callback(@:meta("int32") column:Int, callback:godot.Callable):Void;
	/**
		Returns the custom callback of column [param column].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1317077508)
	@:hash_compatibility(null)
	@:nativeName("get_custom_draw_callback")
	@:argMeta(0, ":meta"("int32"))
	public function get_custom_draw_callback(@:meta("int32") column:Int):godot.Callable;
	/**
		Sets the given column's custom [StyleBox] used to draw the background.
		[b]Note:[/b] If a custom background color is set, the [StyleBox] will be drawn in front of it.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1433009359)
	@:hash_compatibility(null)
	@:nativeName("set_custom_stylebox")
	@:argMeta(0, ":meta"("int32"))
	public function set_custom_stylebox(@:meta("int32") column:Int, stylebox:godot.StyleBox):Void;
	/**
		Returns the given column's custom [StyleBox] used to draw the background.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3362509644.)
	@:hash_compatibility(null)
	@:nativeName("get_custom_stylebox")
	@:argMeta(0, ":meta"("int32"))
	public function get_custom_stylebox(@:meta("int32") column:Int):godot.StyleBox;
#if use_properties
	public extern inline function set_collapsed(v: Bool): Bool {
		set_collapsed_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_collapsed")
	@:native("set_collapsed")
	public function set_collapsed_impl(enable:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_collapsed")
	public function set_collapsed(enable:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2240911060.)
	@:hash_compatibility(null)
	@:nativeName("is_collapsed")
	@:native("is_collapsed")
	public function get_collapsed():Bool;
	/**
		Collapses or uncollapses this [TreeItem] and all the descendants of this item.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_collapsed_recursive")
	public function set_collapsed_recursive(enable:Bool):Void;
	/**
		Returns [code]true[/code] if this [TreeItem], or any of its descendants, is collapsed.
		If [param only_visible] is [code]true[/code] it ignores non-visible [TreeItem]s.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2595650253.)
	@:hash_compatibility(null)
	@:nativeName("is_any_collapsed")
	@:argMeta(0, ":default_value"("false"))
	#if gdscript @:argMeta(0, ":noNullPad"("false")) #end
	public function is_any_collapsed(@:default_value("false") #if gdscript @:noNullPad("false") #end only_visible:Bool = false):Bool;
#if use_properties
	public extern inline function set_visible(v: Bool): Bool {
		set_visible_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_visible")
	@:native("set_visible")
	public function set_visible_impl(enable:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_visible")
	public function set_visible(enable:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2240911060.)
	@:hash_compatibility(null)
	@:nativeName("is_visible")
	@:native("is_visible")
	public function get_visible():Bool;
	/**
		Returns [code]true[/code] if [member visible] is [code]true[/code] and all its ancestors are also visible.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_visible_in_tree")
	public function is_visible_in_tree():Bool;
	/**
		Uncollapses all [TreeItem]s necessary to reveal this [TreeItem], i.e. all ancestor [TreeItem]s.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("uncollapse_tree")
	public function uncollapse_tree():Void;
#if use_properties
	public extern inline function set_custom_minimum_height(v: Int): Int {
		set_custom_minimum_height_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_custom_minimum_height")
	@:native("set_custom_minimum_height")
	@:argMeta(0, ":meta"("int32"))
	public function set_custom_minimum_height_impl(@:meta("int32") height:Int):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_custom_minimum_height")
	@:argMeta(0, ":meta"("int32"))
	public function set_custom_minimum_height(@:meta("int32") height:Int):Void;

#end
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_custom_minimum_height")
	public function get_custom_minimum_height():Int;
	/**
		If [param selectable] is [code]true[/code], the given [param column] is selectable.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(300928843)
	@:hash_compatibility(null)
	@:nativeName("set_selectable")
	@:argMeta(0, ":meta"("int32"))
	public function set_selectable(@:meta("int32") column:Int, selectable:Bool):Void;
	/**
		Returns [code]true[/code] if the given [param column] is selectable.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1116898809)
	@:hash_compatibility(null)
	@:nativeName("is_selectable")
	@:argMeta(0, ":meta"("int32"))
	public function is_selectable(@:meta("int32") column:Int):Bool;
	/**
		Returns [code]true[/code] if the given [param column] is selected.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3067735520.)
	@:hash_compatibility(null)
	@:nativeName("is_selected")
	@:argMeta(0, ":meta"("int32"))
	public function is_selected(@:meta("int32") column:Int):Bool;
	/**
		Selects the given [param column]. If [param set_as_cursor] is [code]true[/code], the [Tree]'s cursor will be moved to this item (only matters if [member Tree.select_mode] is set to [constant Tree.SELECT_MULTI]).
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(972357352)
	@:hash_compatibility([1286410249])
	@:nativeName("select")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":default_value"("true"))
	#if gdscript @:argMeta(1, ":noNullPad"("true")) #end
	public function select(@:meta("int32") column:Int, @:default_value("true") #if gdscript @:noNullPad("true") #end set_as_cursor:Bool = true):Void;
	/**
		Deselects the given column.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("deselect")
	@:argMeta(0, ":meta"("int32"))
	public function deselect(@:meta("int32") column:Int):Void;
	/**
		If [param enabled] is [code]true[/code], the given [param column] is editable.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(300928843)
	@:hash_compatibility(null)
	@:nativeName("set_editable")
	@:argMeta(0, ":meta"("int32"))
	public function set_editable(@:meta("int32") column:Int, enabled:Bool):Void;
	/**
		Returns [code]true[/code] if the given [param column] is editable.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3067735520.)
	@:hash_compatibility(null)
	@:nativeName("is_editable")
	@:argMeta(0, ":meta"("int32"))
	public function is_editable(@:meta("int32") column:Int):Bool;
	/**
		Sets the given column's custom color.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2878471219.)
	@:hash_compatibility(null)
	@:nativeName("set_custom_color")
	@:argMeta(0, ":meta"("int32"))
	public function set_custom_color(@:meta("int32") column:Int, color:godot.Color):Void;
	/**
		Returns the custom color of column [param column].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3457211756.)
	@:hash_compatibility(null)
	@:nativeName("get_custom_color")
	@:argMeta(0, ":meta"("int32"))
	public function get_custom_color(@:meta("int32") column:Int):godot.Color;
	/**
		Resets the color for the given column to default.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("clear_custom_color")
	@:argMeta(0, ":meta"("int32"))
	public function clear_custom_color(@:meta("int32") column:Int):Void;
	/**
		Sets custom font used to draw text in the given [param column].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2637609184.)
	@:hash_compatibility(null)
	@:nativeName("set_custom_font")
	@:argMeta(0, ":meta"("int32"))
	public function set_custom_font(@:meta("int32") column:Int, font:godot.Font):Void;
	/**
		Returns custom font used to draw text in the column [param column].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4244553094.)
	@:hash_compatibility(null)
	@:nativeName("get_custom_font")
	@:argMeta(0, ":meta"("int32"))
	public function get_custom_font(@:meta("int32") column:Int):godot.Font;
	/**
		Sets custom font size used to draw text in the given [param column].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3937882851.)
	@:hash_compatibility(null)
	@:nativeName("set_custom_font_size")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	public function set_custom_font_size(@:meta("int32") column:Int, @:meta("int32") font_size:Int):Void;
	/**
		Returns custom font size used to draw text in the column [param column].
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(923996154)
	@:hash_compatibility(null)
	@:nativeName("get_custom_font_size")
	@:argMeta(0, ":meta"("int32"))
	public function get_custom_font_size(@:meta("int32") column:Int):Int;
	/**
		Sets the given column's custom background color and whether to just use it as an outline.
		[b]Note:[/b] If a custom [StyleBox] is set, the background color will be drawn behind it.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(894174518)
	@:hash_compatibility(null)
	@:nativeName("set_custom_bg_color")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(2, ":default_value"("false"))
	#if gdscript @:argMeta(2, ":noNullPad"("false")) #end
	public function set_custom_bg_color(@:meta("int32") column:Int, color:godot.Color, @:default_value("false") #if gdscript @:noNullPad("false") #end just_outline:Bool = false):Void;
	/**
		Resets the background color for the given column to default.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("clear_custom_bg_color")
	@:argMeta(0, ":meta"("int32"))
	public function clear_custom_bg_color(@:meta("int32") column:Int):Void;
	/**
		Returns the custom background color of column [param column].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3457211756.)
	@:hash_compatibility(null)
	@:nativeName("get_custom_bg_color")
	@:argMeta(0, ":meta"("int32"))
	public function get_custom_bg_color(@:meta("int32") column:Int):godot.Color;
	/**
		Makes a cell with [constant CELL_MODE_CUSTOM] display as a non-flat button with a [StyleBox].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(300928843)
	@:hash_compatibility(null)
	@:nativeName("set_custom_as_button")
	@:argMeta(0, ":meta"("int32"))
	public function set_custom_as_button(@:meta("int32") column:Int, enable:Bool):Void;
	/**
		Returns [code]true[/code] if the cell was made into a button with [method set_custom_as_button].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1116898809)
	@:hash_compatibility(null)
	@:nativeName("is_custom_set_as_button")
	@:argMeta(0, ":meta"("int32"))
	public function is_custom_set_as_button(@:meta("int32") column:Int):Bool;
	/**
		Removes all buttons from all columns of this item.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("clear_buttons")
	public function clear_buttons():Void;
	/**
		Adds a button with [Texture2D] [param button] to the end of the cell at column [param column]. The [param id] is used to identify the button in the according [signal Tree.button_clicked] signal and can be different from the buttons index. If not specified, the next available index is used, which may be retrieved by calling [method get_button_count] immediately before this method. Optionally, the button can be [param disabled] and have a [param tooltip_text]. [param description] is used as the button description for assistive apps.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(973481897)
	@:hash_compatibility([1688223362, 1507727907])
	@:nativeName("add_button")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(2, ":meta"("int32"))
	@:argMeta(2, ":default_value"("-1"))
	#if gdscript @:argMeta(2, ":noNullPad"("-1")) #end
	@:argMeta(3, ":default_value"("false"))
	#if gdscript @:argMeta(3, ":noNullPad"("false")) #end
	@:argMeta(4, ":default_value"("\"\""))
	#if gdscript @:argMeta(4, ":noNullPad"("\"\"")) #end
	@:argMeta(5, ":default_value"("\"\""))
	#if gdscript @:argMeta(5, ":noNullPad"("\"\"")) #end
	public function add_button(@:meta("int32") column:Int, button:godot.Texture2D, @:meta("int32") @:default_value("-1") #if gdscript @:noNullPad("-1") #end id:Int = -1, @:default_value("false") #if gdscript @:noNullPad("false") #end disabled:Bool = false, @:default_value("\"\"") #if gdscript @:noNullPad("\"\"") #end tooltip_text:String = "\"\"", @:default_value("\"\"") #if gdscript @:noNullPad("\"\"") #end description:String = "\"\""):Void;
	/**
		Returns the number of buttons in column [param column].
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(923996154)
	@:hash_compatibility(null)
	@:nativeName("get_button_count")
	@:argMeta(0, ":meta"("int32"))
	public function get_button_count(@:meta("int32") column:Int):Int;
	/**
		Returns the tooltip text for the button at index [param button_index] in column [param column].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1391810591)
	@:hash_compatibility(null)
	@:nativeName("get_button_tooltip_text")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	public function get_button_tooltip_text(@:meta("int32") column:Int, @:meta("int32") button_index:Int):String;
	/**
		Returns the ID for the button at index [param button_index] in column [param column].
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3175239445.)
	@:hash_compatibility(null)
	@:nativeName("get_button_id")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	public function get_button_id(@:meta("int32") column:Int, @:meta("int32") button_index:Int):Int;
	/**
		Returns the button index if there is a button with ID [param id] in column [param column], otherwise returns -1.
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3175239445.)
	@:hash_compatibility(null)
	@:nativeName("get_button_by_id")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	public function get_button_by_id(@:meta("int32") column:Int, @:meta("int32") id:Int):Int;
	/**
		Returns the color of the button with ID [param id] in column [param column]. If the specified button does not exist, returns [constant Color.BLACK].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2165839948.)
	@:hash_compatibility(null)
	@:nativeName("get_button_color")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	public function get_button_color(@:meta("int32") column:Int, @:meta("int32") id:Int):godot.Color;
	/**
		Returns the [Texture2D] of the button at index [param button_index] in column [param column].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2584904275.)
	@:hash_compatibility(null)
	@:nativeName("get_button")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	public function get_button(@:meta("int32") column:Int, @:meta("int32") button_index:Int):godot.Texture2D;
	/**
		Sets the tooltip text for the button at index [param button_index] in the given [param column].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2285447957.)
	@:hash_compatibility(null)
	@:nativeName("set_button_tooltip_text")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	public function set_button_tooltip_text(@:meta("int32") column:Int, @:meta("int32") button_index:Int, tooltip:String):Void;
	/**
		Sets the given column's button [Texture2D] at index [param button_index] to [param button].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(176101966)
	@:hash_compatibility(null)
	@:nativeName("set_button")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	public function set_button(@:meta("int32") column:Int, @:meta("int32") button_index:Int, button:godot.Texture2D):Void;
	/**
		Removes the button at index [param button_index] in column [param column].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3937882851.)
	@:hash_compatibility(null)
	@:nativeName("erase_button")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	public function erase_button(@:meta("int32") column:Int, @:meta("int32") button_index:Int):Void;
	/**
		Sets the given column's button description at index [param button_index] for assistive apps.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2285447957.)
	@:hash_compatibility(null)
	@:nativeName("set_button_description")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	public function set_button_description(@:meta("int32") column:Int, @:meta("int32") button_index:Int, description:String):Void;
	/**
		If [code]true[/code], disables the button at index [param button_index] in the given [param column].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1383440665)
	@:hash_compatibility(null)
	@:nativeName("set_button_disabled")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	public function set_button_disabled(@:meta("int32") column:Int, @:meta("int32") button_index:Int, disabled:Bool):Void;
	/**
		Sets the given column's button color at index [param button_index] to [param color].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3733378741.)
	@:hash_compatibility(null)
	@:nativeName("set_button_color")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	public function set_button_color(@:meta("int32") column:Int, @:meta("int32") button_index:Int, color:godot.Color):Void;
	/**
		Returns [code]true[/code] if the button at index [param button_index] for the given [param column] is disabled.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2522259332.)
	@:hash_compatibility(null)
	@:nativeName("is_button_disabled")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	public function is_button_disabled(@:meta("int32") column:Int, @:meta("int32") button_index:Int):Bool;
	/**
		Sets the given column's tooltip text.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(501894301)
	@:hash_compatibility(null)
	@:nativeName("set_tooltip_text")
	@:argMeta(0, ":meta"("int32"))
	public function set_tooltip_text(@:meta("int32") column:Int, tooltip:String):Void;
	/**
		Returns the given column's tooltip text.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(844755477)
	@:hash_compatibility(null)
	@:nativeName("get_tooltip_text")
	@:argMeta(0, ":meta"("int32"))
	public function get_tooltip_text(@:meta("int32") column:Int):String;
	/**
		Sets the given column's text alignment to [param text_alignment].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3276431499.)
	@:hash_compatibility(null)
	@:nativeName("set_text_alignment")
	@:argMeta(0, ":meta"("int32"))
	public function set_text_alignment(@:meta("int32") column:Int, text_alignment:godot.HorizontalAlignment):Void;
	/**
		Returns the given column's text alignment.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4171562184.)
	@:hash_compatibility(null)
	@:nativeName("get_text_alignment")
	@:argMeta(0, ":meta"("int32"))
	public function get_text_alignment(@:meta("int32") column:Int):godot.HorizontalAlignment;
	/**
		If [param enable] is [code]true[/code], the given [param column] is expanded to the right.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(300928843)
	@:hash_compatibility(null)
	@:nativeName("set_expand_right")
	@:argMeta(0, ":meta"("int32"))
	public function set_expand_right(@:meta("int32") column:Int, enable:Bool):Void;
	/**
		Returns [code]true[/code] if [code]expand_right[/code] is set.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1116898809)
	@:hash_compatibility(null)
	@:nativeName("get_expand_right")
	@:argMeta(0, ":meta"("int32"))
	public function get_expand_right(@:meta("int32") column:Int):Bool;
#if use_properties
	public extern inline function set_disable_folding(v: Bool): Bool {
		set_disable_folding_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_disable_folding")
	@:native("set_disable_folding")
	public function set_disable_folding_impl(disable:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_disable_folding")
	public function set_disable_folding(disable:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_folding_disabled")
	@:native("is_folding_disabled")
	public function get_disable_folding():Bool;
	/**
		Sets [TreeItem]'s ability to accept children.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_accept_children")
	public function set_accept_children(allowed:Bool):Void;
	/**
		Returns [code]true[/code] if this [TreeItem] is allowed to accept children.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_accepting_children")
	public function is_accepting_children():Bool;
	/**
		Creates an item and adds it as a child.
		The new item will be inserted as position [param index] (the default value [code]-1[/code] means the last position), or it will be the last child if [param index] is higher than the child count.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(954243986)
	@:hash_compatibility(null)
	@:nativeName("create_child")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(0, ":default_value"("-1"))
	#if gdscript @:argMeta(0, ":noNullPad"("-1")) #end
	public function create_child(@:meta("int32") @:default_value("-1") #if gdscript @:noNullPad("-1") #end index:Int = -1):godot.TreeItem;
	/**
		Adds a previously unparented [TreeItem] as a direct child of this one. The [param child] item must not be a part of any [Tree] or parented to any [TreeItem]. See also [method remove_child].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1819951137)
	@:hash_compatibility(null)
	@:nativeName("add_child")
	public function add_child(child:godot.TreeItem):Void;
	/**
		Removes the given child [TreeItem] and all its children from the [Tree]. Note that it doesn't free the item from memory, so it can be reused later (see [method add_child]). To completely remove a [TreeItem] use [method Object.free].
		[b]Note:[/b] If you want to move a child from one [Tree] to another, then instead of removing and adding it manually you can use [method move_before] or [method move_after].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1819951137)
	@:hash_compatibility(null)
	@:nativeName("remove_child")
	public function remove_child(child:godot.TreeItem):Void;
	/**
		Returns the [Tree] that owns this TreeItem.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2243340556.)
	@:hash_compatibility(null)
	@:nativeName("get_tree")
	public function get_tree():godot.Tree;
	/**
		Returns the next sibling TreeItem in the tree or a [code]null[/code] object if there is none.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1514277247)
	@:hash_compatibility(null)
	@:nativeName("get_next")
	public function get_next():godot.TreeItem;
	/**
		Returns the previous sibling TreeItem in the tree or a [code]null[/code] object if there is none.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2768121250.)
	@:hash_compatibility(null)
	@:nativeName("get_prev")
	public function get_prev():godot.TreeItem;
	/**
		Returns the parent TreeItem or a [code]null[/code] object if there is none.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1514277247)
	@:hash_compatibility(null)
	@:nativeName("get_parent")
	public function get_parent():godot.TreeItem;
	/**
		Returns the TreeItem's first child.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1514277247)
	@:hash_compatibility(null)
	@:nativeName("get_first_child")
	public function get_first_child():godot.TreeItem;
	/**
		Returns the next TreeItem in the tree (in the context of a depth-first search) or a [code]null[/code] object if there is none.
		If [param wrap] is enabled, the method will wrap around to the first element in the tree when called on the last element, otherwise it returns [code]null[/code].
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1666920593)
	@:hash_compatibility(null)
	@:nativeName("get_next_in_tree")
	@:argMeta(0, ":default_value"("false"))
	#if gdscript @:argMeta(0, ":noNullPad"("false")) #end
	public function get_next_in_tree(@:default_value("false") #if gdscript @:noNullPad("false") #end wrap:Bool = false):godot.TreeItem;
	/**
		Returns the previous TreeItem in the tree (in the context of a depth-first search) or a [code]null[/code] object if there is none.
		If [param wrap] is enabled, the method will wrap around to the last element in the tree when called on the first visible element, otherwise it returns [code]null[/code].
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1666920593)
	@:hash_compatibility(null)
	@:nativeName("get_prev_in_tree")
	@:argMeta(0, ":default_value"("false"))
	#if gdscript @:argMeta(0, ":noNullPad"("false")) #end
	public function get_prev_in_tree(@:default_value("false") #if gdscript @:noNullPad("false") #end wrap:Bool = false):godot.TreeItem;
	/**
		Returns the next visible TreeItem in the tree (in the context of a depth-first search) or a [code]null[/code] object if there is none.
		If [param wrap] is enabled, the method will wrap around to the first visible element in the tree when called on the last visible element, otherwise it returns [code]null[/code].
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1666920593)
	@:hash_compatibility(null)
	@:nativeName("get_next_visible")
	@:argMeta(0, ":default_value"("false"))
	#if gdscript @:argMeta(0, ":noNullPad"("false")) #end
	public function get_next_visible(@:default_value("false") #if gdscript @:noNullPad("false") #end wrap:Bool = false):godot.TreeItem;
	/**
		Returns the previous visible sibling TreeItem in the tree (in the context of a depth-first search) or a [code]null[/code] object if there is none.
		If [param wrap] is enabled, the method will wrap around to the last visible element in the tree when called on the first visible element, otherwise it returns [code]null[/code].
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1666920593)
	@:hash_compatibility(null)
	@:nativeName("get_prev_visible")
	@:argMeta(0, ":default_value"("false"))
	#if gdscript @:argMeta(0, ":noNullPad"("false")) #end
	public function get_prev_visible(@:default_value("false") #if gdscript @:noNullPad("false") #end wrap:Bool = false):godot.TreeItem;
	/**
		Returns a child item by its [param index] (see [method get_child_count]). This method is often used for iterating all children of an item.
		Negative indices access the children from the last one.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(306700752)
	@:hash_compatibility(null)
	@:nativeName("get_child")
	@:argMeta(0, ":meta"("int32"))
	public function get_child(@:meta("int32") index:Int):godot.TreeItem;
	/**
		Returns the number of child items.
	**/
	@:return_value_meta("int32")
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2455072627.)
	@:hash_compatibility(null)
	@:nativeName("get_child_count")
	public function get_child_count():Int;
	/**
		Returns an array of references to the item's children.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2915620761.)
	@:hash_compatibility(null)
	@:nativeName("get_children")
	public function get_children():Array<godot.TreeItem>;
	/**
		Returns the node's order in the tree. For example, if called on the first child item the position is [code]0[/code].
	**/
	@:return_value_meta("int32")
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2455072627.)
	@:hash_compatibility(null)
	@:nativeName("get_index")
	public function get_index():Int;
	/**
		Moves this TreeItem right before the given [param item].
		[b]Note:[/b] You can't move to the root or move the root.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1819951137)
	@:hash_compatibility(null)
	@:nativeName("move_before")
	public function move_before(item:godot.TreeItem):Void;
	/**
		Moves this TreeItem right after the given [param item].
		[b]Note:[/b] You can't move to the root or move the root.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1819951137)
	@:hash_compatibility(null)
	@:nativeName("move_after")
	public function move_after(item:godot.TreeItem):Void;
	/**
		Calls the [param method] on the actual TreeItem and its children recursively. Pass parameters as a comma separated list.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(true)
	@:is_virtual(false)
	@:hash(2866548813.)
	@:hash_compatibility(null)
	@:nativeName("call_recursive")
	public function call_recursive(method:godot.StringName):Void;
}