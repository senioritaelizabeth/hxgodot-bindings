/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	Abstract base class for different font types. It has methods for drawing text and font character introspection.
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(true) @:is_instantiable(false) @:api_type("core") @:is_resource(true) @:is_node(false) extern class Font extends godot.Resource {
	public function new();
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(381264803)
	@:hash_compatibility(null)
	@:nativeName("set_fallbacks")
	public function set_fallbacks(fallbacks:Array<godot.Font>):Void;
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3995934104.)
	@:hash_compatibility(null)
	@:nativeName("get_fallbacks")
	public function get_fallbacks():Array<godot.Font>;
	/**
		Returns [TextServer] RID of the font cache for specific variation.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3275867622.)
	@:hash_compatibility([1851767612, 3344325384., 2553855095., 1222433716, 1149405976])
	@:nativeName("find_variation")
	@:argMeta(1, ":meta"("int32"))
	@:argMeta(1, ":default_value"("0"))
	#if gdscript @:argMeta(1, ":noNullPad"("0")) #end
	@:argMeta(2, ":meta"("float"))
	@:argMeta(2, ":default_value"("0.0"))
	#if gdscript @:argMeta(2, ":noNullPad"("0.0")) #end
	@:argMeta(3, ":default_value"("Transform2D(1, 0, 0, 1, 0, 0)"))
	#if gdscript @:argMeta(3, ":noNullPad"("Transform2D(1, 0, 0, 1, 0, 0)")) #end
	@:argMeta(4, ":meta"("int32"))
	@:argMeta(4, ":default_value"("0"))
	#if gdscript @:argMeta(4, ":noNullPad"("0")) #end
	@:argMeta(5, ":meta"("int32"))
	@:argMeta(5, ":default_value"("0"))
	#if gdscript @:argMeta(5, ":noNullPad"("0")) #end
	@:argMeta(6, ":meta"("int32"))
	@:argMeta(6, ":default_value"("0"))
	#if gdscript @:argMeta(6, ":noNullPad"("0")) #end
	@:argMeta(7, ":meta"("int32"))
	@:argMeta(7, ":default_value"("0"))
	#if gdscript @:argMeta(7, ":noNullPad"("0")) #end
	@:argMeta(8, ":meta"("float"))
	@:argMeta(8, ":default_value"("0.0"))
	#if gdscript @:argMeta(8, ":noNullPad"("0.0")) #end
	@:argMeta(9, ":meta"("int64"))
	@:argMeta(9, ":default_value"("0"))
	#if gdscript @:argMeta(9, ":noNullPad"("0")) #end
	@:argMeta(10, ":default_value"("PackedColorArray()"))
	#if gdscript @:argMeta(10, ":noNullPad"("PackedColorArray()")) #end
	public function find_variation(variation_coordinates:godot.Dictionary, @:meta("int32") @:default_value("0") #if gdscript @:noNullPad("0") #end face_index:Int = 0, @:meta("float") @:default_value("0.0") #if gdscript @:noNullPad("0.0") #end strength:Float = 0., @:default_value("Transform2D(1, 0, 0, 1, 0, 0)") #if gdscript @:noNullPad("Transform2D(1, 0, 0, 1, 0, 0)") #end ?transform:godot.Transform2D, @:meta("int32") @:default_value("0") #if gdscript @:noNullPad("0") #end spacing_top:Int = 0, @:meta("int32") @:default_value("0") #if gdscript @:noNullPad("0") #end spacing_bottom:Int = 0, @:meta("int32") @:default_value("0") #if gdscript @:noNullPad("0") #end spacing_space:Int = 0, @:meta("int32") @:default_value("0") #if gdscript @:noNullPad("0") #end spacing_glyph:Int = 0, @:meta("float") @:default_value("0.0") #if gdscript @:noNullPad("0.0") #end baseline_offset:Float = 0., @:meta("int64") @:default_value("0") #if gdscript @:noNullPad("0") #end palette_index:Int = 0, @:default_value("PackedColorArray()") #if gdscript @:noNullPad("PackedColorArray()") #end ?custom_colors:godot.PackedColorArray):godot.RID;
	/**
		Returns [Array] of valid [Font] [RID]s, which can be passed to the [TextServer] methods.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3995934104.)
	@:hash_compatibility(null)
	@:nativeName("get_rids")
	public function get_rids():Array<godot.RID>;
	/**
		Returns the total average font height (ascent plus descent) in pixels.
		[b]Note:[/b] Real height of the string is context-dependent and can be significantly different from the value returned by this function. Use it only as rough estimate (e.g. as the height of empty line).
	**/
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(378113874)
	@:hash_compatibility(null)
	@:nativeName("get_height")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(0, ":default_value"("16"))
	#if gdscript @:argMeta(0, ":noNullPad"("16")) #end
	public function get_height(@:meta("int32") @:default_value("16") #if gdscript @:noNullPad("16") #end font_size:Int = 16):Float;
	/**
		Returns the maximum font ascent (number of pixels above the baseline) of this font and all fallback fonts.
		[b]Note:[/b] Real ascent of the string is context-dependent and can be significantly different from the value returned by this function. Use it only as rough estimate (e.g. as the ascent of empty line).
	**/
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(378113874)
	@:hash_compatibility(null)
	@:nativeName("get_ascent")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(0, ":default_value"("16"))
	#if gdscript @:argMeta(0, ":noNullPad"("16")) #end
	public function get_ascent(@:meta("int32") @:default_value("16") #if gdscript @:noNullPad("16") #end font_size:Int = 16):Float;
	/**
		Returns the maximum font descent (number of pixels below the baseline) of this font and all fallback fonts.
		[b]Note:[/b] Real descent of the string is context-dependent and can be significantly different from the value returned by this function. Use it only as rough estimate (e.g. as the descent of empty line).
	**/
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(378113874)
	@:hash_compatibility(null)
	@:nativeName("get_descent")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(0, ":default_value"("16"))
	#if gdscript @:argMeta(0, ":noNullPad"("16")) #end
	public function get_descent(@:meta("int32") @:default_value("16") #if gdscript @:noNullPad("16") #end font_size:Int = 16):Float;
	/**
		Returns average pixel offset of the underline below the baseline.
		[b]Note:[/b] Real underline position of the string is context-dependent and can be significantly different from the value returned by this function. Use it only as rough estimate.
	**/
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(378113874)
	@:hash_compatibility(null)
	@:nativeName("get_underline_position")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(0, ":default_value"("16"))
	#if gdscript @:argMeta(0, ":noNullPad"("16")) #end
	public function get_underline_position(@:meta("int32") @:default_value("16") #if gdscript @:noNullPad("16") #end font_size:Int = 16):Float;
	/**
		Returns average thickness of the underline.
		[b]Note:[/b] Real underline thickness of the string is context-dependent and can be significantly different from the value returned by this function. Use it only as rough estimate.
	**/
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(378113874)
	@:hash_compatibility(null)
	@:nativeName("get_underline_thickness")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(0, ":default_value"("16"))
	#if gdscript @:argMeta(0, ":noNullPad"("16")) #end
	public function get_underline_thickness(@:meta("int32") @:default_value("16") #if gdscript @:noNullPad("16") #end font_size:Int = 16):Float;
	/**
		Returns font family name.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(201670096)
	@:hash_compatibility(null)
	@:nativeName("get_font_name")
	public function get_font_name():String;
	/**
		Returns font style name.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(201670096)
	@:hash_compatibility(null)
	@:nativeName("get_font_style_name")
	public function get_font_style_name():String;
	/**
		Returns [Dictionary] with OpenType font name strings (localized font names, version, description, license information, sample text, etc.).
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3102165223.)
	@:hash_compatibility(null)
	@:nativeName("get_ot_name_strings")
	public function get_ot_name_strings():godot.Dictionary;
	/**
		Returns font style flags.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2520224254.)
	@:hash_compatibility(null)
	@:nativeName("get_font_style")
	public function get_font_style():godot.TextServer_FontStyle;
	/**
		Returns weight (boldness) of the font. A value in the [code]100...999[/code] range, normal font weight is [code]400[/code], bold font weight is [code]700[/code].
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_font_weight")
	public function get_font_weight():Int;
	/**
		Returns font stretch amount, compared to a normal width. A percentage value between [code]50%[/code] and [code]200%[/code].
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_font_stretch")
	public function get_font_stretch():Int;
	/**
		Returns the number of predefined color palettes. Palette contains all colors used to render font glyphs. Each palette has the same number of colors.
	**/
	@:return_value_meta("int64")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_palette_count")
	public function get_palette_count():Int;
	/**
		Returns the name of the predefined color palette at [param index]. Palette contains all colors used to render font glyphs. Each palette has the same number of colors.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(844755477)
	@:hash_compatibility(null)
	@:nativeName("get_palette_name")
	@:argMeta(0, ":meta"("int64"))
	public function get_palette_name(@:meta("int64") index:Int):String;
	/**
		Returns the array in the predefined color palette at [param index]. Palette contains all colors used to render font glyphs. Each palette has the same number of colors. Colors can be overridden using [FontVariation].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2552048864.)
	@:hash_compatibility(null)
	@:nativeName("get_palette_colors")
	@:argMeta(0, ":meta"("int64"))
	public function get_palette_colors(@:meta("int64") index:Int):godot.PackedColorArray;
	/**
		Returns the amount of spacing for the given [param spacing] type.
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1310880908)
	@:hash_compatibility(null)
	@:nativeName("get_spacing")
	public function get_spacing(spacing:godot.TextServer_SpacingType):Int;
	/**
		Returns a set of OpenType feature tags. More info: [url=https://docs.microsoft.com/en-us/typography/opentype/spec/featuretags]OpenType feature tags[/url].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3102165223.)
	@:hash_compatibility(null)
	@:nativeName("get_opentype_features")
	public function get_opentype_features():godot.Dictionary;
	/**
		Sets LRU cache capacity for [code]draw_*[/code] methods.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3937882851.)
	@:hash_compatibility(null)
	@:nativeName("set_cache_capacity")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	public function set_cache_capacity(@:meta("int32") single_line:Int, @:meta("int32") multi_line:Int):Void;
	/**
		Returns the size of a bounding box of a single-line string, taking kerning, advance and subpixel positioning into account. See also [method get_multiline_string_size] and [method draw_string].
		For example, to get the string size as displayed by a single-line Label, use:
		[codeblocks]
		[gdscript]
		var string_size = $Label.get_theme_font("font").get_string_size($Label.text, HORIZONTAL_ALIGNMENT_LEFT, -1, $Label.get_theme_font_size("font_size"))
		[/gdscript]
		[csharp]
		Label label = GetNode<Label>("Label");
		Vector2 stringSize = label.GetThemeFont("font").GetStringSize(label.Text, HorizontalAlignment.Left, -1, label.GetThemeFontSize("font_size"));
		[/csharp]
		[/codeblocks]
		[b]Note:[/b] Since kerning, advance and subpixel positioning are taken into account by [method get_string_size], using separate [method get_string_size] calls on substrings of a string then adding the results together will return a different result compared to using a single [method get_string_size] call on the full string.
		[b]Note:[/b] Real height of the string is context-dependent and can be significantly different from the value returned by [method get_height].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1868866121)
	@:hash_compatibility([3678918099.])
	@:nativeName("get_string_size")
	@:argMeta(1, ":default_value"("HorizontalAlignment.HORIZONTAL_ALIGNMENT_LEFT"))
	#if gdscript @:argMeta(1, ":noNullPad"("HorizontalAlignment.HORIZONTAL_ALIGNMENT_LEFT")) #end
	@:argMeta(2, ":meta"("float"))
	@:argMeta(2, ":default_value"("-1"))
	#if gdscript @:argMeta(2, ":noNullPad"("-1")) #end
	@:argMeta(3, ":meta"("int32"))
	@:argMeta(3, ":default_value"("16"))
	#if gdscript @:argMeta(3, ":noNullPad"("16")) #end
	@:argMeta(4, ":default_value"("3"))
	#if gdscript @:argMeta(4, ":noNullPad"("3")) #end
	@:argMeta(5, ":default_value"("TextServer.Direction.DIRECTION_AUTO"))
	#if gdscript @:argMeta(5, ":noNullPad"("TextServer.Direction.DIRECTION_AUTO")) #end
	@:argMeta(6, ":default_value"("TextServer.Orientation.ORIENTATION_HORIZONTAL"))
	#if gdscript @:argMeta(6, ":noNullPad"("TextServer.Orientation.ORIENTATION_HORIZONTAL")) #end
	public function get_string_size(text:String, @:default_value("HorizontalAlignment.HORIZONTAL_ALIGNMENT_LEFT") #if gdscript @:noNullPad("HorizontalAlignment.HORIZONTAL_ALIGNMENT_LEFT") #end alignment:godot.HorizontalAlignment = godot.HorizontalAlignment.HORIZONTAL_ALIGNMENT_LEFT, @:meta("float") @:default_value("-1") #if gdscript @:noNullPad("-1") #end width:Float = -1., @:meta("int32") @:default_value("16") #if gdscript @:noNullPad("16") #end font_size:Int = 16, @:default_value("3") #if gdscript @:noNullPad("3") #end ?justification_flags:godot.TextServer_JustificationFlag, @:default_value("TextServer.Direction.DIRECTION_AUTO") #if gdscript @:noNullPad("TextServer.Direction.DIRECTION_AUTO") #end direction:godot.TextServer_Direction = godot.TextServer_Direction.DIRECTION_AUTO, @:default_value("TextServer.Orientation.ORIENTATION_HORIZONTAL") #if gdscript @:noNullPad("TextServer.Orientation.ORIENTATION_HORIZONTAL") #end orientation:godot.TextServer_Orientation = godot.TextServer_Orientation.ORIENTATION_HORIZONTAL):godot.Vector2;
	/**
		Returns the size of a bounding box of a string broken into the lines, taking kerning and advance into account.
		See also [method draw_multiline_string].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(519636710)
	@:hash_compatibility([2427690650.])
	@:nativeName("get_multiline_string_size")
	@:argMeta(1, ":default_value"("HorizontalAlignment.HORIZONTAL_ALIGNMENT_LEFT"))
	#if gdscript @:argMeta(1, ":noNullPad"("HorizontalAlignment.HORIZONTAL_ALIGNMENT_LEFT")) #end
	@:argMeta(2, ":meta"("float"))
	@:argMeta(2, ":default_value"("-1"))
	#if gdscript @:argMeta(2, ":noNullPad"("-1")) #end
	@:argMeta(3, ":meta"("int32"))
	@:argMeta(3, ":default_value"("16"))
	#if gdscript @:argMeta(3, ":noNullPad"("16")) #end
	@:argMeta(4, ":meta"("int32"))
	@:argMeta(4, ":default_value"("-1"))
	#if gdscript @:argMeta(4, ":noNullPad"("-1")) #end
	@:argMeta(5, ":default_value"("3"))
	#if gdscript @:argMeta(5, ":noNullPad"("3")) #end
	@:argMeta(6, ":default_value"("3"))
	#if gdscript @:argMeta(6, ":noNullPad"("3")) #end
	@:argMeta(7, ":default_value"("TextServer.Direction.DIRECTION_AUTO"))
	#if gdscript @:argMeta(7, ":noNullPad"("TextServer.Direction.DIRECTION_AUTO")) #end
	@:argMeta(8, ":default_value"("TextServer.Orientation.ORIENTATION_HORIZONTAL"))
	#if gdscript @:argMeta(8, ":noNullPad"("TextServer.Orientation.ORIENTATION_HORIZONTAL")) #end
	public function get_multiline_string_size(text:String, @:default_value("HorizontalAlignment.HORIZONTAL_ALIGNMENT_LEFT") #if gdscript @:noNullPad("HorizontalAlignment.HORIZONTAL_ALIGNMENT_LEFT") #end alignment:godot.HorizontalAlignment = godot.HorizontalAlignment.HORIZONTAL_ALIGNMENT_LEFT, @:meta("float") @:default_value("-1") #if gdscript @:noNullPad("-1") #end width:Float = -1., @:meta("int32") @:default_value("16") #if gdscript @:noNullPad("16") #end font_size:Int = 16, @:meta("int32") @:default_value("-1") #if gdscript @:noNullPad("-1") #end max_lines:Int = -1, @:default_value("3") #if gdscript @:noNullPad("3") #end ?brk_flags:godot.TextServer_LineBreakFlag, @:default_value("3") #if gdscript @:noNullPad("3") #end ?justification_flags:godot.TextServer_JustificationFlag, @:default_value("TextServer.Direction.DIRECTION_AUTO") #if gdscript @:noNullPad("TextServer.Direction.DIRECTION_AUTO") #end direction:godot.TextServer_Direction = godot.TextServer_Direction.DIRECTION_AUTO, @:default_value("TextServer.Orientation.ORIENTATION_HORIZONTAL") #if gdscript @:noNullPad("TextServer.Orientation.ORIENTATION_HORIZONTAL") #end orientation:godot.TextServer_Orientation = godot.TextServer_Orientation.ORIENTATION_HORIZONTAL):godot.Vector2;
	/**
		Draw [param text] into a canvas item using the font, at a given position, with [param modulate] color, optionally clipping the width and aligning horizontally. [param pos] specifies the baseline, not the top. To draw from the top, [i]ascent[/i] must be added to the Y axis. If [param oversampling] is greater than zero, it is used as font oversampling factor, otherwise viewport oversampling settings are used.
		See also [method CanvasItem.draw_string].
	**/
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1976686372)
	@:hash_compatibility([1983721962, 2565402639.])
	@:nativeName("draw_string")
	@:argMeta(3, ":default_value"("HorizontalAlignment.HORIZONTAL_ALIGNMENT_LEFT"))
	#if gdscript @:argMeta(3, ":noNullPad"("HorizontalAlignment.HORIZONTAL_ALIGNMENT_LEFT")) #end
	@:argMeta(4, ":meta"("float"))
	@:argMeta(4, ":default_value"("-1"))
	#if gdscript @:argMeta(4, ":noNullPad"("-1")) #end
	@:argMeta(5, ":meta"("int32"))
	@:argMeta(5, ":default_value"("16"))
	#if gdscript @:argMeta(5, ":noNullPad"("16")) #end
	@:argMeta(6, ":default_value"("Color(1, 1, 1, 1)"))
	#if gdscript @:argMeta(6, ":noNullPad"("Color(1, 1, 1, 1)")) #end
	@:argMeta(7, ":default_value"("3"))
	#if gdscript @:argMeta(7, ":noNullPad"("3")) #end
	@:argMeta(8, ":default_value"("TextServer.Direction.DIRECTION_AUTO"))
	#if gdscript @:argMeta(8, ":noNullPad"("TextServer.Direction.DIRECTION_AUTO")) #end
	@:argMeta(9, ":default_value"("TextServer.Orientation.ORIENTATION_HORIZONTAL"))
	#if gdscript @:argMeta(9, ":noNullPad"("TextServer.Orientation.ORIENTATION_HORIZONTAL")) #end
	@:argMeta(10, ":meta"("float"))
	@:argMeta(10, ":default_value"("0.0"))
	#if gdscript @:argMeta(10, ":noNullPad"("0.0")) #end
	public function draw_string(canvas_item:godot.RID, pos:godot.Vector2, text:String, @:default_value("HorizontalAlignment.HORIZONTAL_ALIGNMENT_LEFT") #if gdscript @:noNullPad("HorizontalAlignment.HORIZONTAL_ALIGNMENT_LEFT") #end alignment:godot.HorizontalAlignment = godot.HorizontalAlignment.HORIZONTAL_ALIGNMENT_LEFT, @:meta("float") @:default_value("-1") #if gdscript @:noNullPad("-1") #end width:Float = -1., @:meta("int32") @:default_value("16") #if gdscript @:noNullPad("16") #end font_size:Int = 16, @:default_value("Color(1, 1, 1, 1)") #if gdscript @:noNullPad("Color(1, 1, 1, 1)") #end ?modulate:godot.Color, @:default_value("3") #if gdscript @:noNullPad("3") #end ?justification_flags:godot.TextServer_JustificationFlag, @:default_value("TextServer.Direction.DIRECTION_AUTO") #if gdscript @:noNullPad("TextServer.Direction.DIRECTION_AUTO") #end direction:godot.TextServer_Direction = godot.TextServer_Direction.DIRECTION_AUTO, @:default_value("TextServer.Orientation.ORIENTATION_HORIZONTAL") #if gdscript @:noNullPad("TextServer.Orientation.ORIENTATION_HORIZONTAL") #end orientation:godot.TextServer_Orientation = godot.TextServer_Orientation.ORIENTATION_HORIZONTAL, @:meta("float") @:default_value("0.0") #if gdscript @:noNullPad("0.0") #end oversampling:Float = 0.):Void;
	/**
		Breaks [param text] into lines using rules specified by [param brk_flags] and draws it into a canvas item using the font, at a given position, with [param modulate] color, optionally clipping the width and aligning horizontally. [param pos] specifies the baseline of the first line, not the top. To draw from the top, [i]ascent[/i] must be added to the Y axis. If [param oversampling] is greater than zero, it is used as font oversampling factor, otherwise viewport oversampling settings are used.
		See also [method CanvasItem.draw_multiline_string].
	**/
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2686601589.)
	@:hash_compatibility([1171506176, 348869189])
	@:nativeName("draw_multiline_string")
	@:argMeta(3, ":default_value"("HorizontalAlignment.HORIZONTAL_ALIGNMENT_LEFT"))
	#if gdscript @:argMeta(3, ":noNullPad"("HorizontalAlignment.HORIZONTAL_ALIGNMENT_LEFT")) #end
	@:argMeta(4, ":meta"("float"))
	@:argMeta(4, ":default_value"("-1"))
	#if gdscript @:argMeta(4, ":noNullPad"("-1")) #end
	@:argMeta(5, ":meta"("int32"))
	@:argMeta(5, ":default_value"("16"))
	#if gdscript @:argMeta(5, ":noNullPad"("16")) #end
	@:argMeta(6, ":meta"("int32"))
	@:argMeta(6, ":default_value"("-1"))
	#if gdscript @:argMeta(6, ":noNullPad"("-1")) #end
	@:argMeta(7, ":default_value"("Color(1, 1, 1, 1)"))
	#if gdscript @:argMeta(7, ":noNullPad"("Color(1, 1, 1, 1)")) #end
	@:argMeta(8, ":default_value"("3"))
	#if gdscript @:argMeta(8, ":noNullPad"("3")) #end
	@:argMeta(9, ":default_value"("3"))
	#if gdscript @:argMeta(9, ":noNullPad"("3")) #end
	@:argMeta(10, ":default_value"("TextServer.Direction.DIRECTION_AUTO"))
	#if gdscript @:argMeta(10, ":noNullPad"("TextServer.Direction.DIRECTION_AUTO")) #end
	@:argMeta(11, ":default_value"("TextServer.Orientation.ORIENTATION_HORIZONTAL"))
	#if gdscript @:argMeta(11, ":noNullPad"("TextServer.Orientation.ORIENTATION_HORIZONTAL")) #end
	@:argMeta(12, ":meta"("float"))
	@:argMeta(12, ":default_value"("0.0"))
	#if gdscript @:argMeta(12, ":noNullPad"("0.0")) #end
	public function draw_multiline_string(canvas_item:godot.RID, pos:godot.Vector2, text:String, @:default_value("HorizontalAlignment.HORIZONTAL_ALIGNMENT_LEFT") #if gdscript @:noNullPad("HorizontalAlignment.HORIZONTAL_ALIGNMENT_LEFT") #end alignment:godot.HorizontalAlignment = godot.HorizontalAlignment.HORIZONTAL_ALIGNMENT_LEFT, @:meta("float") @:default_value("-1") #if gdscript @:noNullPad("-1") #end width:Float = -1., @:meta("int32") @:default_value("16") #if gdscript @:noNullPad("16") #end font_size:Int = 16, @:meta("int32") @:default_value("-1") #if gdscript @:noNullPad("-1") #end max_lines:Int = -1, @:default_value("Color(1, 1, 1, 1)") #if gdscript @:noNullPad("Color(1, 1, 1, 1)") #end ?modulate:godot.Color, @:default_value("3") #if gdscript @:noNullPad("3") #end ?brk_flags:godot.TextServer_LineBreakFlag, @:default_value("3") #if gdscript @:noNullPad("3") #end ?justification_flags:godot.TextServer_JustificationFlag, @:default_value("TextServer.Direction.DIRECTION_AUTO") #if gdscript @:noNullPad("TextServer.Direction.DIRECTION_AUTO") #end direction:godot.TextServer_Direction = godot.TextServer_Direction.DIRECTION_AUTO, @:default_value("TextServer.Orientation.ORIENTATION_HORIZONTAL") #if gdscript @:noNullPad("TextServer.Orientation.ORIENTATION_HORIZONTAL") #end orientation:godot.TextServer_Orientation = godot.TextServer_Orientation.ORIENTATION_HORIZONTAL, @:meta("float") @:default_value("0.0") #if gdscript @:noNullPad("0.0") #end oversampling:Float = 0.):Void;
	/**
		Draw [param text] outline into a canvas item using the font, at a given position, with [param modulate] color and [param size] outline size, optionally clipping the width and aligning horizontally. [param pos] specifies the baseline, not the top. To draw from the top, [i]ascent[/i] must be added to the Y axis. If [param oversampling] is greater than zero, it is used as font oversampling factor, otherwise viewport oversampling settings are used.
		See also [method CanvasItem.draw_string_outline].
	**/
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(701417663)
	@:hash_compatibility([623754045, 657875837])
	@:nativeName("draw_string_outline")
	@:argMeta(3, ":default_value"("HorizontalAlignment.HORIZONTAL_ALIGNMENT_LEFT"))
	#if gdscript @:argMeta(3, ":noNullPad"("HorizontalAlignment.HORIZONTAL_ALIGNMENT_LEFT")) #end
	@:argMeta(4, ":meta"("float"))
	@:argMeta(4, ":default_value"("-1"))
	#if gdscript @:argMeta(4, ":noNullPad"("-1")) #end
	@:argMeta(5, ":meta"("int32"))
	@:argMeta(5, ":default_value"("16"))
	#if gdscript @:argMeta(5, ":noNullPad"("16")) #end
	@:argMeta(6, ":meta"("int32"))
	@:argMeta(6, ":default_value"("1"))
	#if gdscript @:argMeta(6, ":noNullPad"("1")) #end
	@:argMeta(7, ":default_value"("Color(1, 1, 1, 1)"))
	#if gdscript @:argMeta(7, ":noNullPad"("Color(1, 1, 1, 1)")) #end
	@:argMeta(8, ":default_value"("3"))
	#if gdscript @:argMeta(8, ":noNullPad"("3")) #end
	@:argMeta(9, ":default_value"("TextServer.Direction.DIRECTION_AUTO"))
	#if gdscript @:argMeta(9, ":noNullPad"("TextServer.Direction.DIRECTION_AUTO")) #end
	@:argMeta(10, ":default_value"("TextServer.Orientation.ORIENTATION_HORIZONTAL"))
	#if gdscript @:argMeta(10, ":noNullPad"("TextServer.Orientation.ORIENTATION_HORIZONTAL")) #end
	@:argMeta(11, ":meta"("float"))
	@:argMeta(11, ":default_value"("0.0"))
	#if gdscript @:argMeta(11, ":noNullPad"("0.0")) #end
	public function draw_string_outline(canvas_item:godot.RID, pos:godot.Vector2, text:String, @:default_value("HorizontalAlignment.HORIZONTAL_ALIGNMENT_LEFT") #if gdscript @:noNullPad("HorizontalAlignment.HORIZONTAL_ALIGNMENT_LEFT") #end alignment:godot.HorizontalAlignment = godot.HorizontalAlignment.HORIZONTAL_ALIGNMENT_LEFT, @:meta("float") @:default_value("-1") #if gdscript @:noNullPad("-1") #end width:Float = -1., @:meta("int32") @:default_value("16") #if gdscript @:noNullPad("16") #end font_size:Int = 16, @:meta("int32") @:default_value("1") #if gdscript @:noNullPad("1") #end size:Int = 1, @:default_value("Color(1, 1, 1, 1)") #if gdscript @:noNullPad("Color(1, 1, 1, 1)") #end ?modulate:godot.Color, @:default_value("3") #if gdscript @:noNullPad("3") #end ?justification_flags:godot.TextServer_JustificationFlag, @:default_value("TextServer.Direction.DIRECTION_AUTO") #if gdscript @:noNullPad("TextServer.Direction.DIRECTION_AUTO") #end direction:godot.TextServer_Direction = godot.TextServer_Direction.DIRECTION_AUTO, @:default_value("TextServer.Orientation.ORIENTATION_HORIZONTAL") #if gdscript @:noNullPad("TextServer.Orientation.ORIENTATION_HORIZONTAL") #end orientation:godot.TextServer_Orientation = godot.TextServer_Orientation.ORIENTATION_HORIZONTAL, @:meta("float") @:default_value("0.0") #if gdscript @:noNullPad("0.0") #end oversampling:Float = 0.):Void;
	/**
		Breaks [param text] to the lines using rules specified by [param brk_flags] and draws text outline into a canvas item using the font, at a given position, with [param modulate] color and [param size] outline size, optionally clipping the width and aligning horizontally. [param pos] specifies the baseline of the first line, not the top. To draw from the top, [i]ascent[/i] must be added to the Y axis. If [param oversampling] is greater than zero, it is used as font oversampling factor, otherwise viewport oversampling settings are used.
		See also [method CanvasItem.draw_multiline_string_outline].
	**/
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4147839237.)
	@:hash_compatibility([3206388178., 1649790182])
	@:nativeName("draw_multiline_string_outline")
	@:argMeta(3, ":default_value"("HorizontalAlignment.HORIZONTAL_ALIGNMENT_LEFT"))
	#if gdscript @:argMeta(3, ":noNullPad"("HorizontalAlignment.HORIZONTAL_ALIGNMENT_LEFT")) #end
	@:argMeta(4, ":meta"("float"))
	@:argMeta(4, ":default_value"("-1"))
	#if gdscript @:argMeta(4, ":noNullPad"("-1")) #end
	@:argMeta(5, ":meta"("int32"))
	@:argMeta(5, ":default_value"("16"))
	#if gdscript @:argMeta(5, ":noNullPad"("16")) #end
	@:argMeta(6, ":meta"("int32"))
	@:argMeta(6, ":default_value"("-1"))
	#if gdscript @:argMeta(6, ":noNullPad"("-1")) #end
	@:argMeta(7, ":meta"("int32"))
	@:argMeta(7, ":default_value"("1"))
	#if gdscript @:argMeta(7, ":noNullPad"("1")) #end
	@:argMeta(8, ":default_value"("Color(1, 1, 1, 1)"))
	#if gdscript @:argMeta(8, ":noNullPad"("Color(1, 1, 1, 1)")) #end
	@:argMeta(9, ":default_value"("3"))
	#if gdscript @:argMeta(9, ":noNullPad"("3")) #end
	@:argMeta(10, ":default_value"("3"))
	#if gdscript @:argMeta(10, ":noNullPad"("3")) #end
	@:argMeta(11, ":default_value"("TextServer.Direction.DIRECTION_AUTO"))
	#if gdscript @:argMeta(11, ":noNullPad"("TextServer.Direction.DIRECTION_AUTO")) #end
	@:argMeta(12, ":default_value"("TextServer.Orientation.ORIENTATION_HORIZONTAL"))
	#if gdscript @:argMeta(12, ":noNullPad"("TextServer.Orientation.ORIENTATION_HORIZONTAL")) #end
	@:argMeta(13, ":meta"("float"))
	@:argMeta(13, ":default_value"("0.0"))
	#if gdscript @:argMeta(13, ":noNullPad"("0.0")) #end
	public function draw_multiline_string_outline(canvas_item:godot.RID, pos:godot.Vector2, text:String, @:default_value("HorizontalAlignment.HORIZONTAL_ALIGNMENT_LEFT") #if gdscript @:noNullPad("HorizontalAlignment.HORIZONTAL_ALIGNMENT_LEFT") #end alignment:godot.HorizontalAlignment = godot.HorizontalAlignment.HORIZONTAL_ALIGNMENT_LEFT, @:meta("float") @:default_value("-1") #if gdscript @:noNullPad("-1") #end width:Float = -1., @:meta("int32") @:default_value("16") #if gdscript @:noNullPad("16") #end font_size:Int = 16, @:meta("int32") @:default_value("-1") #if gdscript @:noNullPad("-1") #end max_lines:Int = -1, @:meta("int32") @:default_value("1") #if gdscript @:noNullPad("1") #end size:Int = 1, @:default_value("Color(1, 1, 1, 1)") #if gdscript @:noNullPad("Color(1, 1, 1, 1)") #end ?modulate:godot.Color, @:default_value("3") #if gdscript @:noNullPad("3") #end ?brk_flags:godot.TextServer_LineBreakFlag, @:default_value("3") #if gdscript @:noNullPad("3") #end ?justification_flags:godot.TextServer_JustificationFlag, @:default_value("TextServer.Direction.DIRECTION_AUTO") #if gdscript @:noNullPad("TextServer.Direction.DIRECTION_AUTO") #end direction:godot.TextServer_Direction = godot.TextServer_Direction.DIRECTION_AUTO, @:default_value("TextServer.Orientation.ORIENTATION_HORIZONTAL") #if gdscript @:noNullPad("TextServer.Orientation.ORIENTATION_HORIZONTAL") #end orientation:godot.TextServer_Orientation = godot.TextServer_Orientation.ORIENTATION_HORIZONTAL, @:meta("float") @:default_value("0.0") #if gdscript @:noNullPad("0.0") #end oversampling:Float = 0.):Void;
	/**
		Returns the size of a character. Does not take kerning into account.
		[b]Note:[/b] Do not use this function to calculate width of the string character by character, use [method get_string_size] or [TextLine] instead. The height returned is the font height (see also [method get_height]) and has no relation to the glyph height.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3016396712.)
	@:hash_compatibility(null)
	@:nativeName("get_char_size")
	@:argMeta(0, ":meta"("char32"))
	@:argMeta(1, ":meta"("int32"))
	public function get_char_size(@:meta("char32") char:Int, @:meta("int32") font_size:Int):godot.Vector2;
	/**
		Draw a single Unicode character [param char] into a canvas item using the font, at a given position, with [param modulate] color. [param pos] specifies the baseline, not the top. To draw from the top, [i]ascent[/i] must be added to the Y axis. If [param oversampling] is greater than zero, it is used as font oversampling factor, otherwise viewport oversampling settings are used.
		[b]Note:[/b] Do not use this function to draw strings character by character, use [method draw_string] or [TextLine] instead.
	**/
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3500170256.)
	@:hash_compatibility([3815617597., 1462476057])
	@:nativeName("draw_char")
	@:argMeta(2, ":meta"("char32"))
	@:argMeta(3, ":meta"("int32"))
	@:argMeta(4, ":default_value"("Color(1, 1, 1, 1)"))
	#if gdscript @:argMeta(4, ":noNullPad"("Color(1, 1, 1, 1)")) #end
	@:argMeta(5, ":meta"("float"))
	@:argMeta(5, ":default_value"("0.0"))
	#if gdscript @:argMeta(5, ":noNullPad"("0.0")) #end
	public function draw_char(canvas_item:godot.RID, pos:godot.Vector2, @:meta("char32") char:Int, @:meta("int32") font_size:Int, @:default_value("Color(1, 1, 1, 1)") #if gdscript @:noNullPad("Color(1, 1, 1, 1)") #end ?modulate:godot.Color, @:meta("float") @:default_value("0.0") #if gdscript @:noNullPad("0.0") #end oversampling:Float = 0.):Float;
	/**
		Draw a single Unicode character [param char] outline into a canvas item using the font, at a given position, with [param modulate] color and [param size] outline size. [param pos] specifies the baseline, not the top. To draw from the top, [i]ascent[/i] must be added to the Y axis. If [param oversampling] is greater than zero, it is used as font oversampling factor, otherwise viewport oversampling settings are used.
		[b]Note:[/b] Do not use this function to draw strings character by character, use [method draw_string] or [TextLine] instead.
	**/
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1684114874)
	@:hash_compatibility([209525354, 4161008124.])
	@:nativeName("draw_char_outline")
	@:argMeta(2, ":meta"("char32"))
	@:argMeta(3, ":meta"("int32"))
	@:argMeta(4, ":meta"("int32"))
	@:argMeta(4, ":default_value"("-1"))
	#if gdscript @:argMeta(4, ":noNullPad"("-1")) #end
	@:argMeta(5, ":default_value"("Color(1, 1, 1, 1)"))
	#if gdscript @:argMeta(5, ":noNullPad"("Color(1, 1, 1, 1)")) #end
	@:argMeta(6, ":meta"("float"))
	@:argMeta(6, ":default_value"("0.0"))
	#if gdscript @:argMeta(6, ":noNullPad"("0.0")) #end
	public function draw_char_outline(canvas_item:godot.RID, pos:godot.Vector2, @:meta("char32") char:Int, @:meta("int32") font_size:Int, @:meta("int32") @:default_value("-1") #if gdscript @:noNullPad("-1") #end size:Int = -1, @:default_value("Color(1, 1, 1, 1)") #if gdscript @:noNullPad("Color(1, 1, 1, 1)") #end ?modulate:godot.Color, @:meta("float") @:default_value("0.0") #if gdscript @:noNullPad("0.0") #end oversampling:Float = 0.):Float;
	/**
		Returns [code]true[/code] if a Unicode [param char] is available in the font.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1116898809)
	@:hash_compatibility(null)
	@:nativeName("has_char")
	@:argMeta(0, ":meta"("char32"))
	public function has_char(@:meta("char32") char:Int):Bool;
	/**
		Returns a string containing all the characters available in the font.
		If a given character is included in more than one font data source, it appears only once in the returned string.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(201670096)
	@:hash_compatibility(null)
	@:nativeName("get_supported_chars")
	public function get_supported_chars():String;
	/**
		Returns [code]true[/code] if the font supports the given language (as a [url=https://en.wikipedia.org/wiki/ISO_639-1]ISO 639[/url] code).
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3927539163.)
	@:hash_compatibility(null)
	@:nativeName("is_language_supported")
	public function is_language_supported(language:String):Bool;
	/**
		Returns [code]true[/code] if the font supports the given script (as a [url=https://en.wikipedia.org/wiki/ISO_15924]ISO 15924[/url] code).
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3927539163.)
	@:hash_compatibility(null)
	@:nativeName("is_script_supported")
	public function is_script_supported(script:String):Bool;
	/**
		Returns list of OpenType features supported by font.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3102165223.)
	@:hash_compatibility(null)
	@:nativeName("get_supported_feature_list")
	public function get_supported_feature_list():godot.Dictionary;
	/**
		Returns list of supported [url=https://docs.microsoft.com/en-us/typography/opentype/spec/dvaraxisreg]variation coordinates[/url], each coordinate is returned as [code]tag: Vector3i(min_value,max_value,default_value)[/code].
		Font variations allow for continuous change of glyph characteristics along some given design axis, such as weight, width or slant.
		To print available variation axes of a variable font:
		[codeblock]
		var fv = FontVariation.new()
		fv.base_font = load("res://RobotoFlex.ttf")
		var variation_list = fv.get_supported_variation_list()
		for tag in variation_list:
			var name = TextServerManager.get_primary_interface().tag_to_name(tag)
			var values = variation_list[tag]
			print("variation axis: %s (%d)\n\tmin, max, default: %s" % [name, tag, values])
		[/codeblock]
		[b]Note:[/b] To set and get variation coordinates of a [FontVariation], use [member FontVariation.variation_opentype].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3102165223.)
	@:hash_compatibility(null)
	@:nativeName("get_supported_variation_list")
	public function get_supported_variation_list():godot.Dictionary;
	/**
		Returns number of faces in the TrueType / OpenType collection.
	**/
	@:return_value_meta("int64")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_face_count")
	public function get_face_count():Int;
}