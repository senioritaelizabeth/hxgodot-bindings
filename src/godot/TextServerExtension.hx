/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	External [TextServer] implementations should inherit from this class.
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(true) @:is_instantiable(true) @:api_type("core") @:is_resource(true) @:is_node(false) extern class TextServerExtension extends godot.TextServer {
	public function new();
	/**
		Returns [code]true[/code] if the server supports a feature.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(3967367083.)
	@:hash_compatibility(null)
	@:nativeName("_has_feature")
	public function _has_feature(feature:godot.TextServer_Feature):Bool;
	/**
		Returns the name of the server interface.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(201670096)
	@:hash_compatibility(null)
	@:nativeName("_get_name")
	public function _get_name():String;
	/**
		Returns text server features, see [enum TextServer.Feature].
	**/
	@:return_value_meta("int64")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("_get_features")
	public function _get_features():Int;
	/**
		Frees an object created by this [TextServer].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(2722037293.)
	@:hash_compatibility(null)
	@:nativeName("_free_rid")
	public function _free_rid(rid:godot.RID):Void;
	/**
		Returns [code]true[/code] if [param rid] is valid resource owned by this text server.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(3521089500.)
	@:hash_compatibility(null)
	@:nativeName("_has")
	public function _has(rid:godot.RID):Bool;
	/**
		Loads optional TextServer database (e.g. ICU break iterators and dictionaries).
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(2323990056.)
	@:hash_compatibility(null)
	@:nativeName("_load_support_data")
	public function _load_support_data(filename:String):Bool;
	/**
		Returns default TextServer database (e.g. ICU break iterators and dictionaries) filename.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(201670096)
	@:hash_compatibility(null)
	@:nativeName("_get_support_data_filename")
	public function _get_support_data_filename():String;
	/**
		Returns TextServer database (e.g. ICU break iterators and dictionaries) description.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(201670096)
	@:hash_compatibility(null)
	@:nativeName("_get_support_data_info")
	public function _get_support_data_info():String;
	/**
		Saves optional TextServer database (e.g. ICU break iterators and dictionaries) to the file.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(3927539163.)
	@:hash_compatibility(null)
	@:nativeName("_save_support_data")
	public function _save_support_data(filename:String):Bool;
	/**
		Returns default TextServer database (e.g. ICU break iterators and dictionaries).
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(2362200018.)
	@:hash_compatibility(null)
	@:nativeName("_get_support_data")
	public function _get_support_data():godot.PackedByteArray;
	/**
		Returns [code]true[/code] if the locale requires text server support data for line/word breaking.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(3927539163.)
	@:hash_compatibility(null)
	@:nativeName("_is_locale_using_support_data")
	public function _is_locale_using_support_data(locale:String):Bool;
	/**
		Returns [code]true[/code] if locale is right-to-left.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(3927539163.)
	@:hash_compatibility(null)
	@:nativeName("_is_locale_right_to_left")
	public function _is_locale_right_to_left(locale:String):Bool;
	/**
		Converts the given readable name of a feature, variation, script, or language to an OpenType tag.
	**/
	@:return_value_meta("int64")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(1321353865)
	@:hash_compatibility(null)
	@:nativeName("_name_to_tag")
	public function _name_to_tag(name:String):Int;
	/**
		Converts the given OpenType tag to the readable name of a feature, variation, script, or language.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(844755477)
	@:hash_compatibility(null)
	@:nativeName("_tag_to_name")
	@:argMeta(0, ":meta"("int64"))
	public function _tag_to_name(@:meta("int64") tag:Int):String;
	/**
		Creates a new, empty font cache entry resource.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(529393457)
	@:hash_compatibility(null)
	@:nativeName("_create_font")
	public function _create_font():godot.RID;
	/**
		Optional, implement if font supports extra spacing or baseline offset.
		Creates a new variation existing font which is reusing the same glyph cache and font data.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(41030802)
	@:hash_compatibility(null)
	@:nativeName("_create_font_linked_variation")
	public function _create_font_linked_variation(font_rid:godot.RID):godot.RID;
	/**
		Sets font source data, e.g contents of the dynamic font source file.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(1355495400)
	@:hash_compatibility(null)
	@:nativeName("_font_set_data")
	public function _font_set_data(font_rid:godot.RID, data:godot.PackedByteArray):Void;
	/**
		Sets an active face index in the TrueType / OpenType collection.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(3411492887.)
	@:hash_compatibility(null)
	@:nativeName("_font_set_face_index")
	@:argMeta(1, ":meta"("int64"))
	public function _font_set_face_index(font_rid:godot.RID, @:meta("int64") face_index:Int):Void;
	/**
		Returns an active face index in the TrueType / OpenType collection.
	**/
	@:return_value_meta("int64")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(2198884583.)
	@:hash_compatibility(null)
	@:nativeName("_font_get_face_index")
	public function _font_get_face_index(font_rid:godot.RID):Int;
	/**
		Returns number of faces in the TrueType / OpenType collection.
	**/
	@:return_value_meta("int64")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(2198884583.)
	@:hash_compatibility(null)
	@:nativeName("_font_get_face_count")
	public function _font_get_face_count(font_rid:godot.RID):Int;
	/**
		Sets the font style flags.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(898466325)
	@:hash_compatibility(null)
	@:nativeName("_font_set_style")
	public function _font_set_style(font_rid:godot.RID, style:godot.TextServer_FontStyle):Void;
	/**
		Returns font style flags.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(3082502592.)
	@:hash_compatibility(null)
	@:nativeName("_font_get_style")
	public function _font_get_style(font_rid:godot.RID):godot.TextServer_FontStyle;
	/**
		Sets the font family name.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(2726140452.)
	@:hash_compatibility(null)
	@:nativeName("_font_set_name")
	public function _font_set_name(font_rid:godot.RID, name:String):Void;
	/**
		Returns font family name.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(642473191)
	@:hash_compatibility(null)
	@:nativeName("_font_get_name")
	public function _font_get_name(font_rid:godot.RID):String;
	/**
		Returns [Dictionary] with OpenType font name strings (localized font names, version, description, license information, sample text, etc.).
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(1882737106)
	@:hash_compatibility(null)
	@:nativeName("_font_get_ot_name_strings")
	public function _font_get_ot_name_strings(font_rid:godot.RID):godot.Dictionary;
	/**
		Sets the font style name.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(2726140452.)
	@:hash_compatibility(null)
	@:nativeName("_font_set_style_name")
	public function _font_set_style_name(font_rid:godot.RID, name_style:String):Void;
	/**
		Returns font style name.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(642473191)
	@:hash_compatibility(null)
	@:nativeName("_font_get_style_name")
	public function _font_get_style_name(font_rid:godot.RID):String;
	/**
		Sets weight (boldness) of the font. A value in the [code]100...999[/code] range, normal font weight is [code]400[/code], bold font weight is [code]700[/code].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(3411492887.)
	@:hash_compatibility(null)
	@:nativeName("_font_set_weight")
	@:argMeta(1, ":meta"("int64"))
	public function _font_set_weight(font_rid:godot.RID, @:meta("int64") weight:Int):Void;
	/**
		Returns weight (boldness) of the font. A value in the [code]100...999[/code] range, normal font weight is [code]400[/code], bold font weight is [code]700[/code].
	**/
	@:return_value_meta("int64")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(2198884583.)
	@:hash_compatibility(null)
	@:nativeName("_font_get_weight")
	public function _font_get_weight(font_rid:godot.RID):Int;
	/**
		Sets font stretch amount, compared to a normal width. A percentage value between [code]50%[/code] and [code]200%[/code].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(3411492887.)
	@:hash_compatibility(null)
	@:nativeName("_font_set_stretch")
	@:argMeta(1, ":meta"("int64"))
	public function _font_set_stretch(font_rid:godot.RID, @:meta("int64") stretch:Int):Void;
	/**
		Returns font stretch amount, compared to a normal width. A percentage value between [code]50%[/code] and [code]200%[/code].
	**/
	@:return_value_meta("int64")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(2198884583.)
	@:hash_compatibility(null)
	@:nativeName("_font_get_stretch")
	public function _font_get_stretch(font_rid:godot.RID):Int;
	/**
		Sets font anti-aliasing mode.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(958337235)
	@:hash_compatibility(null)
	@:nativeName("_font_set_antialiasing")
	public function _font_set_antialiasing(font_rid:godot.RID, antialiasing:godot.TextServer_FontAntialiasing):Void;
	/**
		Returns font anti-aliasing mode.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(3389420495.)
	@:hash_compatibility(null)
	@:nativeName("_font_get_antialiasing")
	public function _font_get_antialiasing(font_rid:godot.RID):godot.TextServer_FontAntialiasing;
	/**
		If set to [code]true[/code], embedded font bitmap loading is disabled.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(1265174801)
	@:hash_compatibility(null)
	@:nativeName("_font_set_disable_embedded_bitmaps")
	public function _font_set_disable_embedded_bitmaps(font_rid:godot.RID, disable_embedded_bitmaps:Bool):Void;
	/**
		Returns whether the font's embedded bitmap loading is disabled.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(4155700596.)
	@:hash_compatibility(null)
	@:nativeName("_font_get_disable_embedded_bitmaps")
	public function _font_get_disable_embedded_bitmaps(font_rid:godot.RID):Bool;
	/**
		If set to [code]true[/code] font texture mipmap generation is enabled.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(1265174801)
	@:hash_compatibility(null)
	@:nativeName("_font_set_generate_mipmaps")
	public function _font_set_generate_mipmaps(font_rid:godot.RID, generate_mipmaps:Bool):Void;
	/**
		Returns [code]true[/code] if font texture mipmap generation is enabled.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(4155700596.)
	@:hash_compatibility(null)
	@:nativeName("_font_get_generate_mipmaps")
	public function _font_get_generate_mipmaps(font_rid:godot.RID):Bool;
	/**
		If set to [code]true[/code], glyphs of all sizes are rendered using single multichannel signed distance field generated from the dynamic font vector data. MSDF rendering allows displaying the font at any scaling factor without blurriness, and without incurring a CPU cost when the font size changes (since the font no longer needs to be rasterized on the CPU). As a downside, font hinting is not available with MSDF. The lack of font hinting may result in less crisp and less readable fonts at small sizes.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(1265174801)
	@:hash_compatibility(null)
	@:nativeName("_font_set_multichannel_signed_distance_field")
	public function _font_set_multichannel_signed_distance_field(font_rid:godot.RID, msdf:Bool):Void;
	/**
		Returns [code]true[/code] if glyphs of all sizes are rendered using single multichannel signed distance field generated from the dynamic font vector data.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(4155700596.)
	@:hash_compatibility(null)
	@:nativeName("_font_is_multichannel_signed_distance_field")
	public function _font_is_multichannel_signed_distance_field(font_rid:godot.RID):Bool;
	/**
		Sets the width of the range around the shape between the minimum and maximum representable signed distance.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(3411492887.)
	@:hash_compatibility(null)
	@:nativeName("_font_set_msdf_pixel_range")
	@:argMeta(1, ":meta"("int64"))
	public function _font_set_msdf_pixel_range(font_rid:godot.RID, @:meta("int64") msdf_pixel_range:Int):Void;
	/**
		Returns the width of the range around the shape between the minimum and maximum representable signed distance.
	**/
	@:return_value_meta("int64")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(2198884583.)
	@:hash_compatibility(null)
	@:nativeName("_font_get_msdf_pixel_range")
	public function _font_get_msdf_pixel_range(font_rid:godot.RID):Int;
	/**
		Sets source font size used to generate MSDF textures.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(3411492887.)
	@:hash_compatibility(null)
	@:nativeName("_font_set_msdf_size")
	@:argMeta(1, ":meta"("int64"))
	public function _font_set_msdf_size(font_rid:godot.RID, @:meta("int64") msdf_size:Int):Void;
	/**
		Returns source font size used to generate MSDF textures.
	**/
	@:return_value_meta("int64")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(2198884583.)
	@:hash_compatibility(null)
	@:nativeName("_font_get_msdf_size")
	public function _font_get_msdf_size(font_rid:godot.RID):Int;
	/**
		Sets bitmap font fixed size. If set to value greater than zero, same cache entry will be used for all font sizes.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(3411492887.)
	@:hash_compatibility(null)
	@:nativeName("_font_set_fixed_size")
	@:argMeta(1, ":meta"("int64"))
	public function _font_set_fixed_size(font_rid:godot.RID, @:meta("int64") fixed_size:Int):Void;
	/**
		Returns bitmap font fixed size.
	**/
	@:return_value_meta("int64")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(2198884583.)
	@:hash_compatibility(null)
	@:nativeName("_font_get_fixed_size")
	public function _font_get_fixed_size(font_rid:godot.RID):Int;
	/**
		Sets bitmap font scaling mode. This property is used only if [code]fixed_size[/code] is greater than zero.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(1029390307)
	@:hash_compatibility(null)
	@:nativeName("_font_set_fixed_size_scale_mode")
	public function _font_set_fixed_size_scale_mode(font_rid:godot.RID, fixed_size_scale_mode:godot.TextServer_FixedSizeScaleMode):Void;
	/**
		Returns bitmap font scaling mode.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(4113120379.)
	@:hash_compatibility(null)
	@:nativeName("_font_get_fixed_size_scale_mode")
	public function _font_get_fixed_size_scale_mode(font_rid:godot.RID):godot.TextServer_FixedSizeScaleMode;
	/**
		If set to [code]true[/code], system fonts can be automatically used as fallbacks.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(1265174801)
	@:hash_compatibility(null)
	@:nativeName("_font_set_allow_system_fallback")
	public function _font_set_allow_system_fallback(font_rid:godot.RID, allow_system_fallback:Bool):Void;
	/**
		Returns [code]true[/code] if system fonts can be automatically used as fallbacks.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(4155700596.)
	@:hash_compatibility(null)
	@:nativeName("_font_is_allow_system_fallback")
	public function _font_is_allow_system_fallback(font_rid:godot.RID):Bool;
	/**
		Frees all automatically loaded system fonts.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("_font_clear_system_fallback_cache")
	public function _font_clear_system_fallback_cache():Void;
	/**
		If set to [code]true[/code] auto-hinting is preferred over font built-in hinting.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(1265174801)
	@:hash_compatibility(null)
	@:nativeName("_font_set_force_autohinter")
	public function _font_set_force_autohinter(font_rid:godot.RID, force_autohinter:Bool):Void;
	/**
		Returns [code]true[/code] if auto-hinting is supported and preferred over font built-in hinting.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(4155700596.)
	@:hash_compatibility(null)
	@:nativeName("_font_is_force_autohinter")
	public function _font_is_force_autohinter(font_rid:godot.RID):Bool;
	/**
		If set to [code]true[/code], color modulation is applied when drawing colored glyphs, otherwise it's applied to the monochrome glyphs only.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(1265174801)
	@:hash_compatibility(null)
	@:nativeName("_font_set_modulate_color_glyphs")
	public function _font_set_modulate_color_glyphs(font_rid:godot.RID, modulate:Bool):Void;
	/**
		Returns [code]true[/code] if color modulation is applied when drawing the font's colored glyphs.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(4155700596.)
	@:hash_compatibility(null)
	@:nativeName("_font_is_modulate_color_glyphs")
	public function _font_is_modulate_color_glyphs(font_rid:godot.RID):Bool;
	/**
		Returns the number of predefined color palettes. Palette contains all colors used to render font glyphs. Each palette has the same number of colors.
	**/
	@:return_value_meta("int64")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(2198884583.)
	@:hash_compatibility(null)
	@:nativeName("_font_get_palette_count")
	public function _font_get_palette_count(font_rid:godot.RID):Int;
	/**
		Returns the name of the predefined color palette at [param index]. Palette contains all colors used to render font glyphs. Each palette has the same number of colors.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(1464764419)
	@:hash_compatibility(null)
	@:nativeName("_font_get_palette_name")
	@:argMeta(1, ":meta"("int64"))
	public function _font_get_palette_name(font_rid:godot.RID, @:meta("int64") index:Int):String;
	/**
		Returns the array in the predefined color palette at [param index]. Palette contains all colors used to render font glyphs. Each palette has the same number of colors. Colors can be overridden using [method _font_set_palette_custom_colors].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(1595517857)
	@:hash_compatibility(null)
	@:nativeName("_font_get_palette_colors")
	@:argMeta(1, ":meta"("int64"))
	public function _font_get_palette_colors(font_rid:godot.RID, @:meta("int64") index:Int):godot.PackedColorArray;
	/**
		Sets array of custom colors to override predefined palette. Set to empty array to reset overrides. Use [code]Color(0, 0, 0, 0)[/code], to keep predefined palette color at specific position.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(4037098590.)
	@:hash_compatibility(null)
	@:nativeName("_font_set_palette_custom_colors")
	public function _font_set_palette_custom_colors(font_rid:godot.RID, colors:godot.PackedColorArray):Void;
	/**
		Returns array of custom colors to override predefined palette.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(1569415609)
	@:hash_compatibility(null)
	@:nativeName("_font_get_palette_custom_colors")
	public function _font_get_palette_custom_colors(font_rid:godot.RID):godot.PackedColorArray;
	/**
		Returns used palette index.
	**/
	@:return_value_meta("int64")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(2198884583.)
	@:hash_compatibility(null)
	@:nativeName("_font_get_used_palette")
	public function _font_get_used_palette(font_rid:godot.RID):Int;
	/**
		Sets used palette index.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(3411492887.)
	@:hash_compatibility(null)
	@:nativeName("_font_set_used_palette")
	@:argMeta(1, ":meta"("int64"))
	public function _font_set_used_palette(font_rid:godot.RID, @:meta("int64") index:Int):Void;
	/**
		Sets font hinting mode. Used by dynamic fonts only.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(1520010864)
	@:hash_compatibility(null)
	@:nativeName("_font_set_hinting")
	public function _font_set_hinting(font_rid:godot.RID, hinting:godot.TextServer_Hinting):Void;
	/**
		Returns the font hinting mode. Used by dynamic fonts only.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(3971592737.)
	@:hash_compatibility(null)
	@:nativeName("_font_get_hinting")
	public function _font_get_hinting(font_rid:godot.RID):godot.TextServer_Hinting;
	/**
		Sets font subpixel glyph positioning mode.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(3830459669.)
	@:hash_compatibility(null)
	@:nativeName("_font_set_subpixel_positioning")
	public function _font_set_subpixel_positioning(font_rid:godot.RID, subpixel_positioning:godot.TextServer_SubpixelPositioning):Void;
	/**
		Returns font subpixel glyph positioning mode.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(2752233671.)
	@:hash_compatibility(null)
	@:nativeName("_font_get_subpixel_positioning")
	public function _font_get_subpixel_positioning(font_rid:godot.RID):godot.TextServer_SubpixelPositioning;
	/**
		Sets glyph position rounding behavior. If set to [code]true[/code], when aligning glyphs to the pixel boundaries rounding remainders are accumulated to ensure more uniform glyph distribution. This setting has no effect if subpixel positioning is enabled.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(1265174801)
	@:hash_compatibility(null)
	@:nativeName("_font_set_keep_rounding_remainders")
	public function _font_set_keep_rounding_remainders(font_rid:godot.RID, keep_rounding_remainders:Bool):Void;
	/**
		Returns glyph position rounding behavior. If set to [code]true[/code], when aligning glyphs to the pixel boundaries rounding remainders are accumulated to ensure more uniform glyph distribution. This setting has no effect if subpixel positioning is enabled.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(4155700596.)
	@:hash_compatibility(null)
	@:nativeName("_font_get_keep_rounding_remainders")
	public function _font_get_keep_rounding_remainders(font_rid:godot.RID):Bool;
	/**
		Sets font embolden strength. If [param strength] is not equal to zero, emboldens the font outlines. Negative values reduce the outline thickness.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(1794382983)
	@:hash_compatibility(null)
	@:nativeName("_font_set_embolden")
	@:argMeta(1, ":meta"("double"))
	public function _font_set_embolden(font_rid:godot.RID, @:meta("double") strength:Float):Void;
	/**
		Returns font embolden strength.
	**/
	@:return_value_meta("double")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(866169185)
	@:hash_compatibility(null)
	@:nativeName("_font_get_embolden")
	public function _font_get_embolden(font_rid:godot.RID):Float;
	/**
		Sets the spacing for [param spacing] to [param value] in pixels (not relative to the font size).
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(1307259930)
	@:hash_compatibility(null)
	@:nativeName("_font_set_spacing")
	@:argMeta(2, ":meta"("int64"))
	public function _font_set_spacing(font_rid:godot.RID, spacing:godot.TextServer_SpacingType, @:meta("int64") value:Int):Void;
	/**
		Returns the spacing for [param spacing] in pixels (not relative to the font size).
	**/
	@:return_value_meta("int64")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(1213653558)
	@:hash_compatibility(null)
	@:nativeName("_font_get_spacing")
	public function _font_get_spacing(font_rid:godot.RID, spacing:godot.TextServer_SpacingType):Int;
	/**
		Sets extra baseline offset (as a fraction of font height).
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(1794382983)
	@:hash_compatibility(null)
	@:nativeName("_font_set_baseline_offset")
	@:argMeta(1, ":meta"("double"))
	public function _font_set_baseline_offset(font_rid:godot.RID, @:meta("double") baseline_offset:Float):Void;
	/**
		Returns extra baseline offset (as a fraction of font height).
	**/
	@:return_value_meta("double")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(866169185)
	@:hash_compatibility(null)
	@:nativeName("_font_get_baseline_offset")
	public function _font_get_baseline_offset(font_rid:godot.RID):Float;
	/**
		Sets 2D transform, applied to the font outlines, can be used for slanting, flipping, and rotating glyphs.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(1246044741)
	@:hash_compatibility(null)
	@:nativeName("_font_set_transform")
	public function _font_set_transform(font_rid:godot.RID, transform:godot.Transform2D):Void;
	/**
		Returns 2D transform applied to the font outlines.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(213527486)
	@:hash_compatibility(null)
	@:nativeName("_font_get_transform")
	public function _font_get_transform(font_rid:godot.RID):godot.Transform2D;
	/**
		Sets variation coordinates for the specified font cache entry.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(1217542888)
	@:hash_compatibility(null)
	@:nativeName("_font_set_variation_coordinates")
	public function _font_set_variation_coordinates(font_rid:godot.RID, variation_coordinates:godot.Dictionary):Void;
	/**
		Returns variation coordinates for the specified font cache entry.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(1882737106)
	@:hash_compatibility(null)
	@:nativeName("_font_get_variation_coordinates")
	public function _font_get_variation_coordinates(font_rid:godot.RID):godot.Dictionary;
	/**
		If set to a positive value, overrides the oversampling factor of the viewport this font is used in. See [member Viewport.oversampling]. This value doesn't override the [code skip-lint]oversampling[/code] parameter of [code skip-lint]draw_*[/code] methods. Used by dynamic fonts only.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(1794382983)
	@:hash_compatibility(null)
	@:nativeName("_font_set_oversampling")
	@:argMeta(1, ":meta"("double"))
	public function _font_set_oversampling(font_rid:godot.RID, @:meta("double") oversampling:Float):Void;
	/**
		Returns oversampling factor override. If set to a positive value, overrides the oversampling factor of the viewport this font is used in. See [member Viewport.oversampling]. This value doesn't override the [code skip-lint]oversampling[/code] parameter of [code skip-lint]draw_*[/code] methods. Used by dynamic fonts only.
	**/
	@:return_value_meta("double")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(866169185)
	@:hash_compatibility(null)
	@:nativeName("_font_get_oversampling")
	public function _font_get_oversampling(font_rid:godot.RID):Float;
	/**
		Returns list of the font sizes in the cache. Each size is [Vector2i] with font size and outline size.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(2684255073.)
	@:hash_compatibility(null)
	@:nativeName("_font_get_size_cache_list")
	public function _font_get_size_cache_list(font_rid:godot.RID):Array<godot.Vector2i>;
	/**
		Removes all font sizes from the cache entry.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(2722037293.)
	@:hash_compatibility(null)
	@:nativeName("_font_clear_size_cache")
	public function _font_clear_size_cache(font_rid:godot.RID):Void;
	/**
		Removes specified font size from the cache entry.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(2450610377.)
	@:hash_compatibility(null)
	@:nativeName("_font_remove_size_cache")
	public function _font_remove_size_cache(font_rid:godot.RID, size:godot.Vector2i):Void;
	/**
		Returns font cache information, each entry contains the following fields: [code]Vector2i size_px[/code] - font size in pixels, [code]float viewport_oversampling[/code] - viewport oversampling factor, [code]int glyphs[/code] - number of rendered glyphs, [code]int textures[/code] - number of used textures, [code]int textures_size[/code] - size of texture data in bytes.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(2684255073.)
	@:hash_compatibility(null)
	@:nativeName("_font_get_size_cache_info")
	public function _font_get_size_cache_info(font_rid:godot.RID):Array<godot.Dictionary>;
	/**
		Sets the font ascent (number of pixels above the baseline).
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(1892459533)
	@:hash_compatibility(null)
	@:nativeName("_font_set_ascent")
	@:argMeta(1, ":meta"("int64"))
	@:argMeta(2, ":meta"("double"))
	public function _font_set_ascent(font_rid:godot.RID, @:meta("int64") size:Int, @:meta("double") ascent:Float):Void;
	/**
		Returns the font ascent (number of pixels above the baseline).
	**/
	@:return_value_meta("double")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(755457166)
	@:hash_compatibility(null)
	@:nativeName("_font_get_ascent")
	@:argMeta(1, ":meta"("int64"))
	public function _font_get_ascent(font_rid:godot.RID, @:meta("int64") size:Int):Float;
	/**
		Sets the font descent (number of pixels below the baseline).
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(1892459533)
	@:hash_compatibility(null)
	@:nativeName("_font_set_descent")
	@:argMeta(1, ":meta"("int64"))
	@:argMeta(2, ":meta"("double"))
	public function _font_set_descent(font_rid:godot.RID, @:meta("int64") size:Int, @:meta("double") descent:Float):Void;
	/**
		Returns the font descent (number of pixels below the baseline).
	**/
	@:return_value_meta("double")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(755457166)
	@:hash_compatibility(null)
	@:nativeName("_font_get_descent")
	@:argMeta(1, ":meta"("int64"))
	public function _font_get_descent(font_rid:godot.RID, @:meta("int64") size:Int):Float;
	/**
		Sets pixel offset of the underline below the baseline.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(1892459533)
	@:hash_compatibility(null)
	@:nativeName("_font_set_underline_position")
	@:argMeta(1, ":meta"("int64"))
	@:argMeta(2, ":meta"("double"))
	public function _font_set_underline_position(font_rid:godot.RID, @:meta("int64") size:Int, @:meta("double") underline_position:Float):Void;
	/**
		Returns pixel offset of the underline below the baseline.
	**/
	@:return_value_meta("double")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(755457166)
	@:hash_compatibility(null)
	@:nativeName("_font_get_underline_position")
	@:argMeta(1, ":meta"("int64"))
	public function _font_get_underline_position(font_rid:godot.RID, @:meta("int64") size:Int):Float;
	/**
		Sets thickness of the underline in pixels.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(1892459533)
	@:hash_compatibility(null)
	@:nativeName("_font_set_underline_thickness")
	@:argMeta(1, ":meta"("int64"))
	@:argMeta(2, ":meta"("double"))
	public function _font_set_underline_thickness(font_rid:godot.RID, @:meta("int64") size:Int, @:meta("double") underline_thickness:Float):Void;
	/**
		Returns thickness of the underline in pixels.
	**/
	@:return_value_meta("double")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(755457166)
	@:hash_compatibility(null)
	@:nativeName("_font_get_underline_thickness")
	@:argMeta(1, ":meta"("int64"))
	public function _font_get_underline_thickness(font_rid:godot.RID, @:meta("int64") size:Int):Float;
	/**
		Sets scaling factor of the color bitmap font.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(1892459533)
	@:hash_compatibility(null)
	@:nativeName("_font_set_scale")
	@:argMeta(1, ":meta"("int64"))
	@:argMeta(2, ":meta"("double"))
	public function _font_set_scale(font_rid:godot.RID, @:meta("int64") size:Int, @:meta("double") scale:Float):Void;
	/**
		Returns scaling factor of the color bitmap font.
	**/
	@:return_value_meta("double")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(755457166)
	@:hash_compatibility(null)
	@:nativeName("_font_get_scale")
	@:argMeta(1, ":meta"("int64"))
	public function _font_get_scale(font_rid:godot.RID, @:meta("int64") size:Int):Float;
	/**
		Returns number of textures used by font cache entry.
	**/
	@:return_value_meta("int64")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(1311001310)
	@:hash_compatibility(null)
	@:nativeName("_font_get_texture_count")
	public function _font_get_texture_count(font_rid:godot.RID, size:godot.Vector2i):Int;
	/**
		Removes all textures from font cache entry.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(2450610377.)
	@:hash_compatibility(null)
	@:nativeName("_font_clear_textures")
	public function _font_clear_textures(font_rid:godot.RID, size:godot.Vector2i):Void;
	/**
		Removes specified texture from the cache entry.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(3810512262.)
	@:hash_compatibility(null)
	@:nativeName("_font_remove_texture")
	@:argMeta(2, ":meta"("int64"))
	public function _font_remove_texture(font_rid:godot.RID, size:godot.Vector2i, @:meta("int64") texture_index:Int):Void;
	/**
		Sets font cache texture image data.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(2354485091.)
	@:hash_compatibility(null)
	@:nativeName("_font_set_texture_image")
	@:argMeta(2, ":meta"("int64"))
	public function _font_set_texture_image(font_rid:godot.RID, size:godot.Vector2i, @:meta("int64") texture_index:Int, image:godot.Image):Void;
	/**
		Returns font cache texture image data.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(2451761155.)
	@:hash_compatibility(null)
	@:nativeName("_font_get_texture_image")
	@:argMeta(2, ":meta"("int64"))
	public function _font_get_texture_image(font_rid:godot.RID, size:godot.Vector2i, @:meta("int64") texture_index:Int):godot.Image;
	/**
		Sets array containing glyph packing data.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(3005398047.)
	@:hash_compatibility(null)
	@:nativeName("_font_set_texture_offsets")
	@:argMeta(2, ":meta"("int64"))
	public function _font_set_texture_offsets(font_rid:godot.RID, size:godot.Vector2i, @:meta("int64") texture_index:Int, offset:godot.PackedInt32Array):Void;
	/**
		Returns array containing glyph packing data.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(3420028887.)
	@:hash_compatibility(null)
	@:nativeName("_font_get_texture_offsets")
	@:argMeta(2, ":meta"("int64"))
	public function _font_get_texture_offsets(font_rid:godot.RID, size:godot.Vector2i, @:meta("int64") texture_index:Int):godot.PackedInt32Array;
	/**
		Returns list of rendered glyphs in the cache entry.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(46086620)
	@:hash_compatibility(null)
	@:nativeName("_font_get_glyph_list")
	public function _font_get_glyph_list(font_rid:godot.RID, size:godot.Vector2i):godot.PackedInt32Array;
	/**
		Removes all rendered glyph information from the cache entry.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(2450610377.)
	@:hash_compatibility(null)
	@:nativeName("_font_clear_glyphs")
	public function _font_clear_glyphs(font_rid:godot.RID, size:godot.Vector2i):Void;
	/**
		Removes specified rendered glyph information from the cache entry.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(3810512262.)
	@:hash_compatibility(null)
	@:nativeName("_font_remove_glyph")
	@:argMeta(2, ":meta"("int64"))
	public function _font_remove_glyph(font_rid:godot.RID, size:godot.Vector2i, @:meta("int64") glyph:Int):Void;
	/**
		Returns glyph advance (offset of the next glyph).
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(2555689501.)
	@:hash_compatibility(null)
	@:nativeName("_font_get_glyph_advance")
	@:argMeta(1, ":meta"("int64"))
	@:argMeta(2, ":meta"("int64"))
	public function _font_get_glyph_advance(font_rid:godot.RID, @:meta("int64") size:Int, @:meta("int64") glyph:Int):godot.Vector2;
	/**
		Sets glyph advance (offset of the next glyph).
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(3219397315.)
	@:hash_compatibility(null)
	@:nativeName("_font_set_glyph_advance")
	@:argMeta(1, ":meta"("int64"))
	@:argMeta(2, ":meta"("int64"))
	public function _font_set_glyph_advance(font_rid:godot.RID, @:meta("int64") size:Int, @:meta("int64") glyph:Int, advance:godot.Vector2):Void;
	/**
		Returns glyph offset from the baseline.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(513728628)
	@:hash_compatibility(null)
	@:nativeName("_font_get_glyph_offset")
	@:argMeta(2, ":meta"("int64"))
	public function _font_get_glyph_offset(font_rid:godot.RID, size:godot.Vector2i, @:meta("int64") glyph:Int):godot.Vector2;
	/**
		Sets glyph offset from the baseline.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(1812632090)
	@:hash_compatibility(null)
	@:nativeName("_font_set_glyph_offset")
	@:argMeta(2, ":meta"("int64"))
	public function _font_set_glyph_offset(font_rid:godot.RID, size:godot.Vector2i, @:meta("int64") glyph:Int, offset:godot.Vector2):Void;
	/**
		Returns size of the glyph.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(513728628)
	@:hash_compatibility(null)
	@:nativeName("_font_get_glyph_size")
	@:argMeta(2, ":meta"("int64"))
	public function _font_get_glyph_size(font_rid:godot.RID, size:godot.Vector2i, @:meta("int64") glyph:Int):godot.Vector2;
	/**
		Sets size of the glyph.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(1812632090)
	@:hash_compatibility(null)
	@:nativeName("_font_set_glyph_size")
	@:argMeta(2, ":meta"("int64"))
	public function _font_set_glyph_size(font_rid:godot.RID, size:godot.Vector2i, @:meta("int64") glyph:Int, gl_size:godot.Vector2):Void;
	/**
		Returns rectangle in the cache texture containing the glyph.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(2274268786.)
	@:hash_compatibility(null)
	@:nativeName("_font_get_glyph_uv_rect")
	@:argMeta(2, ":meta"("int64"))
	public function _font_get_glyph_uv_rect(font_rid:godot.RID, size:godot.Vector2i, @:meta("int64") glyph:Int):godot.Rect2;
	/**
		Sets rectangle in the cache texture containing the glyph.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(1973324081)
	@:hash_compatibility(null)
	@:nativeName("_font_set_glyph_uv_rect")
	@:argMeta(2, ":meta"("int64"))
	public function _font_set_glyph_uv_rect(font_rid:godot.RID, size:godot.Vector2i, @:meta("int64") glyph:Int, uv_rect:godot.Rect2):Void;
	/**
		Returns index of the cache texture containing the glyph.
	**/
	@:return_value_meta("int64")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(4292800474.)
	@:hash_compatibility(null)
	@:nativeName("_font_get_glyph_texture_idx")
	@:argMeta(2, ":meta"("int64"))
	public function _font_get_glyph_texture_idx(font_rid:godot.RID, size:godot.Vector2i, @:meta("int64") glyph:Int):Int;
	/**
		Sets index of the cache texture containing the glyph.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(4254580980.)
	@:hash_compatibility(null)
	@:nativeName("_font_set_glyph_texture_idx")
	@:argMeta(2, ":meta"("int64"))
	@:argMeta(3, ":meta"("int64"))
	public function _font_set_glyph_texture_idx(font_rid:godot.RID, size:godot.Vector2i, @:meta("int64") glyph:Int, @:meta("int64") texture_idx:Int):Void;
	/**
		Returns resource ID of the cache texture containing the glyph.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(1451696141)
	@:hash_compatibility(null)
	@:nativeName("_font_get_glyph_texture_rid")
	@:argMeta(2, ":meta"("int64"))
	public function _font_get_glyph_texture_rid(font_rid:godot.RID, size:godot.Vector2i, @:meta("int64") glyph:Int):godot.RID;
	/**
		Returns size of the cache texture containing the glyph.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(513728628)
	@:hash_compatibility(null)
	@:nativeName("_font_get_glyph_texture_size")
	@:argMeta(2, ":meta"("int64"))
	public function _font_get_glyph_texture_size(font_rid:godot.RID, size:godot.Vector2i, @:meta("int64") glyph:Int):godot.Vector2;
	/**
		Returns outline contours of the glyph.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(2903964473.)
	@:hash_compatibility(null)
	@:nativeName("_font_get_glyph_contours")
	@:argMeta(1, ":meta"("int64"))
	@:argMeta(2, ":meta"("int64"))
	public function _font_get_glyph_contours(font_rid:godot.RID, @:meta("int64") size:Int, @:meta("int64") index:Int):godot.Dictionary;
	/**
		Returns list of the kerning overrides.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(1778388067)
	@:hash_compatibility(null)
	@:nativeName("_font_get_kerning_list")
	@:argMeta(1, ":meta"("int64"))
	public function _font_get_kerning_list(font_rid:godot.RID, @:meta("int64") size:Int):Array<godot.Vector2i>;
	/**
		Removes all kerning overrides.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(3411492887.)
	@:hash_compatibility(null)
	@:nativeName("_font_clear_kerning_map")
	@:argMeta(1, ":meta"("int64"))
	public function _font_clear_kerning_map(font_rid:godot.RID, @:meta("int64") size:Int):Void;
	/**
		Removes kerning override for the pair of glyphs.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(2141860016)
	@:hash_compatibility(null)
	@:nativeName("_font_remove_kerning")
	@:argMeta(1, ":meta"("int64"))
	public function _font_remove_kerning(font_rid:godot.RID, @:meta("int64") size:Int, glyph_pair:godot.Vector2i):Void;
	/**
		Sets kerning for the pair of glyphs.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(3630965883.)
	@:hash_compatibility(null)
	@:nativeName("_font_set_kerning")
	@:argMeta(1, ":meta"("int64"))
	public function _font_set_kerning(font_rid:godot.RID, @:meta("int64") size:Int, glyph_pair:godot.Vector2i, kerning:godot.Vector2):Void;
	/**
		Returns kerning for the pair of glyphs.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(1019980169)
	@:hash_compatibility(null)
	@:nativeName("_font_get_kerning")
	@:argMeta(1, ":meta"("int64"))
	public function _font_get_kerning(font_rid:godot.RID, @:meta("int64") size:Int, glyph_pair:godot.Vector2i):godot.Vector2;
	/**
		Returns the glyph index of a [param char], optionally modified by the [param variation_selector].
	**/
	@:return_value_meta("int64")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(1765635060)
	@:hash_compatibility(null)
	@:nativeName("_font_get_glyph_index")
	@:argMeta(1, ":meta"("int64"))
	@:argMeta(2, ":meta"("int64"))
	@:argMeta(3, ":meta"("int64"))
	public function _font_get_glyph_index(font_rid:godot.RID, @:meta("int64") size:Int, @:meta("int64") char:Int, @:meta("int64") variation_selector:Int):Int;
	/**
		Returns character code associated with [param glyph_index], or [code]0[/code] if [param glyph_index] is invalid.
	**/
	@:return_value_meta("int64")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(2156738276.)
	@:hash_compatibility(null)
	@:nativeName("_font_get_char_from_glyph_index")
	@:argMeta(1, ":meta"("int64"))
	@:argMeta(2, ":meta"("int64"))
	public function _font_get_char_from_glyph_index(font_rid:godot.RID, @:meta("int64") size:Int, @:meta("int64") glyph_index:Int):Int;
	/**
		Returns [code]true[/code] if a Unicode [param char] is available in the font.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(3120086654.)
	@:hash_compatibility(null)
	@:nativeName("_font_has_char")
	@:argMeta(1, ":meta"("int64"))
	public function _font_has_char(font_rid:godot.RID, @:meta("int64") char:Int):Bool;
	/**
		Returns a string containing all the characters available in the font.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(642473191)
	@:hash_compatibility(null)
	@:nativeName("_font_get_supported_chars")
	public function _font_get_supported_chars(font_rid:godot.RID):String;
	/**
		Returns an array containing all glyph indices in the font.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(788230395)
	@:hash_compatibility(null)
	@:nativeName("_font_get_supported_glyphs")
	public function _font_get_supported_glyphs(font_rid:godot.RID):godot.PackedInt32Array;
	/**
		Renders the range of characters to the font cache texture.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(4254580980.)
	@:hash_compatibility(null)
	@:nativeName("_font_render_range")
	@:argMeta(2, ":meta"("int64"))
	@:argMeta(3, ":meta"("int64"))
	public function _font_render_range(font_rid:godot.RID, size:godot.Vector2i, @:meta("int64") start:Int, @:meta("int64") end:Int):Void;
	/**
		Renders specified glyph to the font cache texture.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(3810512262.)
	@:hash_compatibility(null)
	@:nativeName("_font_render_glyph")
	@:argMeta(2, ":meta"("int64"))
	public function _font_render_glyph(font_rid:godot.RID, size:godot.Vector2i, @:meta("int64") index:Int):Void;
	/**
		Draws single glyph into a canvas item at the position, using [param font_rid] at the size [param size]. If [param oversampling] is greater than zero, it is used as font oversampling factor, otherwise viewport oversampling settings are used.
	**/
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(404525066)
	@:hash_compatibility([309868464])
	@:nativeName("_font_draw_glyph")
	@:argMeta(2, ":meta"("int64"))
	@:argMeta(4, ":meta"("int64"))
	@:argMeta(6, ":meta"("float"))
	public function _font_draw_glyph(font_rid:godot.RID, canvas:godot.RID, @:meta("int64") size:Int, pos:godot.Vector2, @:meta("int64") index:Int, color:godot.Color, @:meta("float") oversampling:Float):Void;
	/**
		Draws single glyph outline of size [param outline_size] into a canvas item at the position, using [param font_rid] at the size [param size]. If [param oversampling] is greater than zero, it is used as font oversampling factor, otherwise viewport oversampling settings are used.
	**/
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(940535541)
	@:hash_compatibility([3090733778.])
	@:nativeName("_font_draw_glyph_outline")
	@:argMeta(2, ":meta"("int64"))
	@:argMeta(3, ":meta"("int64"))
	@:argMeta(5, ":meta"("int64"))
	@:argMeta(7, ":meta"("float"))
	public function _font_draw_glyph_outline(font_rid:godot.RID, canvas:godot.RID, @:meta("int64") size:Int, @:meta("int64") outline_size:Int, pos:godot.Vector2, @:meta("int64") index:Int, color:godot.Color, @:meta("float") oversampling:Float):Void;
	/**
		Returns [code]true[/code] if the font supports the given language (as a [url=https://en.wikipedia.org/wiki/ISO_639-1]ISO 639[/url] code).
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(3199320846.)
	@:hash_compatibility(null)
	@:nativeName("_font_is_language_supported")
	public function _font_is_language_supported(font_rid:godot.RID, language:String):Bool;
	/**
		Adds override for [method _font_is_language_supported].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(2313957094.)
	@:hash_compatibility(null)
	@:nativeName("_font_set_language_support_override")
	public function _font_set_language_support_override(font_rid:godot.RID, language:String, supported:Bool):Void;
	/**
		Returns [code]true[/code] if support override is enabled for the [param language].
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(2829184646.)
	@:hash_compatibility(null)
	@:nativeName("_font_get_language_support_override")
	public function _font_get_language_support_override(font_rid:godot.RID, language:String):Bool;
	/**
		Remove language support override.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(2726140452.)
	@:hash_compatibility(null)
	@:nativeName("_font_remove_language_support_override")
	public function _font_remove_language_support_override(font_rid:godot.RID, language:String):Void;
	/**
		Returns list of language support overrides.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(2801473409.)
	@:hash_compatibility(null)
	@:nativeName("_font_get_language_support_overrides")
	public function _font_get_language_support_overrides(font_rid:godot.RID):godot.PackedStringArray;
	/**
		Returns [code]true[/code] if the font supports the given script (as a [url=https://en.wikipedia.org/wiki/ISO_15924]ISO 15924[/url] code).
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(3199320846.)
	@:hash_compatibility(null)
	@:nativeName("_font_is_script_supported")
	public function _font_is_script_supported(font_rid:godot.RID, script:String):Bool;
	/**
		Adds override for [method _font_is_script_supported].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(2313957094.)
	@:hash_compatibility(null)
	@:nativeName("_font_set_script_support_override")
	public function _font_set_script_support_override(font_rid:godot.RID, script:String, supported:Bool):Void;
	/**
		Returns [code]true[/code] if support override is enabled for the [param script].
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(2829184646.)
	@:hash_compatibility(null)
	@:nativeName("_font_get_script_support_override")
	public function _font_get_script_support_override(font_rid:godot.RID, script:String):Bool;
	/**
		Removes script support override.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(2726140452.)
	@:hash_compatibility(null)
	@:nativeName("_font_remove_script_support_override")
	public function _font_remove_script_support_override(font_rid:godot.RID, script:String):Void;
	/**
		Returns list of script support overrides.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(2801473409.)
	@:hash_compatibility(null)
	@:nativeName("_font_get_script_support_overrides")
	public function _font_get_script_support_overrides(font_rid:godot.RID):godot.PackedStringArray;
	/**
		Sets font OpenType feature set override.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(1217542888)
	@:hash_compatibility(null)
	@:nativeName("_font_set_opentype_feature_overrides")
	public function _font_set_opentype_feature_overrides(font_rid:godot.RID, overrides:godot.Dictionary):Void;
	/**
		Returns font OpenType feature set override.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(1882737106)
	@:hash_compatibility(null)
	@:nativeName("_font_get_opentype_feature_overrides")
	public function _font_get_opentype_feature_overrides(font_rid:godot.RID):godot.Dictionary;
	/**
		Returns the dictionary of the supported OpenType features.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(1882737106)
	@:hash_compatibility(null)
	@:nativeName("_font_supported_feature_list")
	public function _font_supported_feature_list(font_rid:godot.RID):godot.Dictionary;
	/**
		Returns the dictionary of the supported OpenType variation coordinates.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(1882737106)
	@:hash_compatibility(null)
	@:nativeName("_font_supported_variation_list")
	public function _font_supported_variation_list(font_rid:godot.RID):godot.Dictionary;
	/**
		Returns the font oversampling factor, shared by all fonts in the TextServer.
	**/
	@:return_value_meta("double")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(1740695150)
	@:hash_compatibility(null)
	@:nativeName("_font_get_global_oversampling")
	public function _font_get_global_oversampling():Float;
	/**
		Sets oversampling factor, shared by all font in the TextServer.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("_font_set_global_oversampling")
	@:argMeta(0, ":meta"("double"))
	public function _font_set_global_oversampling(@:meta("double") oversampling:Float):Void;
	/**
		Increases the reference count of the specified oversampling level. This method is called by [Viewport], and should not be used directly.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("_reference_oversampling_level")
	@:argMeta(0, ":meta"("double"))
	public function _reference_oversampling_level(@:meta("double") oversampling:Float):Void;
	/**
		Decreases the reference count of the specified oversampling level, and frees the font cache for oversampling level when the reference count reaches zero. This method is called by [Viewport], and should not be used directly.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("_unreference_oversampling_level")
	@:argMeta(0, ":meta"("double"))
	public function _unreference_oversampling_level(@:meta("double") oversampling:Float):Void;
	/**
		Returns size of the replacement character (box with character hexadecimal code that is drawn in place of invalid characters).
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(3016396712.)
	@:hash_compatibility(null)
	@:nativeName("_get_hex_code_box_size")
	@:argMeta(0, ":meta"("int64"))
	@:argMeta(1, ":meta"("int64"))
	public function _get_hex_code_box_size(@:meta("int64") size:Int, @:meta("int64") index:Int):godot.Vector2;
	/**
		Draws box displaying character hexadecimal code.
	**/
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(1602046441)
	@:hash_compatibility(null)
	@:nativeName("_draw_hex_code_box")
	@:argMeta(1, ":meta"("int64"))
	@:argMeta(3, ":meta"("int64"))
	public function _draw_hex_code_box(canvas:godot.RID, @:meta("int64") size:Int, pos:godot.Vector2, @:meta("int64") index:Int, color:godot.Color):Void;
	/**
		Creates a new buffer for complex text layout, with the given [param direction] and [param orientation].
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(1431128392)
	@:hash_compatibility(null)
	@:nativeName("_create_shaped_text")
	public function _create_shaped_text(direction:godot.TextServer_Direction, orientation:godot.TextServer_Orientation):godot.RID;
	/**
		Clears text buffer (removes text and inline objects).
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(2722037293.)
	@:hash_compatibility(null)
	@:nativeName("_shaped_text_clear")
	public function _shaped_text_clear(shaped:godot.RID):Void;
	/**
		Duplicates shaped text buffer.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(41030802)
	@:hash_compatibility(null)
	@:nativeName("_shaped_text_duplicate")
	public function _shaped_text_duplicate(shaped:godot.RID):godot.RID;
	/**
		Sets desired text direction. If set to [constant TextServer.DIRECTION_AUTO], direction will be detected based on the buffer contents and current locale.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(4276135416.)
	@:hash_compatibility(null)
	@:nativeName("_shaped_text_set_direction")
	public function _shaped_text_set_direction(shaped:godot.RID, direction:godot.TextServer_Direction):Void;
	/**
		Returns direction of the text.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(3065904362.)
	@:hash_compatibility(null)
	@:nativeName("_shaped_text_get_direction")
	public function _shaped_text_get_direction(shaped:godot.RID):godot.TextServer_Direction;
	/**
		Returns direction of the text, inferred by the BiDi algorithm.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(3065904362.)
	@:hash_compatibility(null)
	@:nativeName("_shaped_text_get_inferred_direction")
	public function _shaped_text_get_inferred_direction(shaped:godot.RID):godot.TextServer_Direction;
	/**
		Overrides BiDi for the structured text.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(684822712)
	@:hash_compatibility(null)
	@:nativeName("_shaped_text_set_bidi_override")
	public function _shaped_text_set_bidi_override(shaped:godot.RID, _override:GodotArray):Void;
	/**
		Sets custom punctuation character list, used for word breaking. If set to empty string, server defaults are used.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(2726140452.)
	@:hash_compatibility(null)
	@:nativeName("_shaped_text_set_custom_punctuation")
	public function _shaped_text_set_custom_punctuation(shaped:godot.RID, punct:String):Void;
	/**
		Returns custom punctuation character list, used for word breaking. If set to empty string, server defaults are used.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(642473191)
	@:hash_compatibility(null)
	@:nativeName("_shaped_text_get_custom_punctuation")
	public function _shaped_text_get_custom_punctuation(shaped:godot.RID):String;
	/**
		Sets ellipsis character used for text clipping.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(3411492887.)
	@:hash_compatibility(null)
	@:nativeName("_shaped_text_set_custom_ellipsis")
	@:argMeta(1, ":meta"("int64"))
	public function _shaped_text_set_custom_ellipsis(shaped:godot.RID, @:meta("int64") char:Int):Void;
	/**
		Returns ellipsis character used for text clipping.
	**/
	@:return_value_meta("int64")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(2198884583.)
	@:hash_compatibility(null)
	@:nativeName("_shaped_text_get_custom_ellipsis")
	public function _shaped_text_get_custom_ellipsis(shaped:godot.RID):Int;
	/**
		Sets desired text orientation.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(2306444742.)
	@:hash_compatibility(null)
	@:nativeName("_shaped_text_set_orientation")
	public function _shaped_text_set_orientation(shaped:godot.RID, orientation:godot.TextServer_Orientation):Void;
	/**
		Returns text orientation.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(3142708106.)
	@:hash_compatibility(null)
	@:nativeName("_shaped_text_get_orientation")
	public function _shaped_text_get_orientation(shaped:godot.RID):godot.TextServer_Orientation;
	/**
		If set to [code]true[/code] text buffer will display invalid characters as hexadecimal codes, otherwise nothing is displayed.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(1265174801)
	@:hash_compatibility(null)
	@:nativeName("_shaped_text_set_preserve_invalid")
	public function _shaped_text_set_preserve_invalid(shaped:godot.RID, enabled:Bool):Void;
	/**
		Returns [code]true[/code] if text buffer is configured to display hexadecimal codes in place of invalid characters.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(4155700596.)
	@:hash_compatibility(null)
	@:nativeName("_shaped_text_get_preserve_invalid")
	public function _shaped_text_get_preserve_invalid(shaped:godot.RID):Bool;
	/**
		If set to [code]true[/code] text buffer will display control characters.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(1265174801)
	@:hash_compatibility(null)
	@:nativeName("_shaped_text_set_preserve_control")
	public function _shaped_text_set_preserve_control(shaped:godot.RID, enabled:Bool):Void;
	/**
		Returns [code]true[/code] if text buffer is configured to display control characters.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(4155700596.)
	@:hash_compatibility(null)
	@:nativeName("_shaped_text_get_preserve_control")
	public function _shaped_text_get_preserve_control(shaped:godot.RID):Bool;
	/**
		Sets extra spacing added between glyphs or lines in pixels.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(1307259930)
	@:hash_compatibility(null)
	@:nativeName("_shaped_text_set_spacing")
	@:argMeta(2, ":meta"("int64"))
	public function _shaped_text_set_spacing(shaped:godot.RID, spacing:godot.TextServer_SpacingType, @:meta("int64") value:Int):Void;
	/**
		Returns extra spacing added between glyphs or lines in pixels.
	**/
	@:return_value_meta("int64")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(1213653558)
	@:hash_compatibility(null)
	@:nativeName("_shaped_text_get_spacing")
	public function _shaped_text_get_spacing(shaped:godot.RID, spacing:godot.TextServer_SpacingType):Int;
	/**
		Adds text span and font to draw it to the text buffer.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(875249313)
	@:hash_compatibility(null)
	@:nativeName("_shaped_text_add_string")
	@:argMeta(3, ":meta"("int64"))
	public function _shaped_text_add_string(shaped:godot.RID, text:String, fonts:Array<godot.RID>, @:meta("int64") size:Int, opentype_features:godot.Dictionary, language:String, meta:Dynamic):Bool;
	/**
		Adds inline object to the text buffer, [param key] must be unique. In the text, object is represented as [param length] object replacement characters.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(2452224230.)
	@:hash_compatibility(null)
	@:nativeName("_shaped_text_add_object")
	@:argMeta(4, ":meta"("int64"))
	@:argMeta(5, ":meta"("double"))
	public function _shaped_text_add_object(shaped:godot.RID, key:Dynamic, size:godot.Vector2, inline_align:godot.InlineAlignment, @:meta("int64") length:Int, @:meta("double") baseline:Float):Bool;
	/**
		Sets new size and alignment of embedded object.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(2747466775.)
	@:hash_compatibility(null)
	@:nativeName("_shaped_text_resize_object")
	@:argMeta(4, ":meta"("double"))
	public function _shaped_text_resize_object(shaped:godot.RID, key:Dynamic, size:godot.Vector2, inline_align:godot.InlineAlignment, @:meta("double") baseline:Float):Bool;
	/**
		Returns [code]true[/code] if an object with [param key] is embedded in this shaped text buffer.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(2360964694.)
	@:hash_compatibility(null)
	@:nativeName("_shaped_text_has_object")
	public function _shaped_text_has_object(shaped:godot.RID, key:Dynamic):Bool;
	/**
		Returns the text buffer source text, including object replacement characters.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(642473191)
	@:hash_compatibility(null)
	@:nativeName("_shaped_get_text")
	public function _shaped_get_text(shaped:godot.RID):String;
	/**
		Returns number of text spans added using [method _shaped_text_add_string] or [method _shaped_text_add_object].
	**/
	@:return_value_meta("int64")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(2198884583.)
	@:hash_compatibility(null)
	@:nativeName("_shaped_get_span_count")
	public function _shaped_get_span_count(shaped:godot.RID):Int;
	/**
		Returns text span metadata.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(4069510997.)
	@:hash_compatibility(null)
	@:nativeName("_shaped_get_span_meta")
	@:argMeta(1, ":meta"("int64"))
	public function _shaped_get_span_meta(shaped:godot.RID, @:meta("int64") index:Int):Dynamic;
	/**
		Returns text embedded object key.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(4069510997.)
	@:hash_compatibility(null)
	@:nativeName("_shaped_get_span_embedded_object")
	@:argMeta(1, ":meta"("int64"))
	public function _shaped_get_span_embedded_object(shaped:godot.RID, @:meta("int64") index:Int):Dynamic;
	/**
		Returns the text span source text.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(1464764419)
	@:hash_compatibility(null)
	@:nativeName("_shaped_get_span_text")
	@:argMeta(1, ":meta"("int64"))
	public function _shaped_get_span_text(shaped:godot.RID, @:meta("int64") index:Int):String;
	/**
		Returns the text span embedded object key.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(4069510997.)
	@:hash_compatibility(null)
	@:nativeName("_shaped_get_span_object")
	@:argMeta(1, ":meta"("int64"))
	public function _shaped_get_span_object(shaped:godot.RID, @:meta("int64") index:Int):Dynamic;
	/**
		Changes text span font, font size, and OpenType features, without changing the text.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(2569459151.)
	@:hash_compatibility(null)
	@:nativeName("_shaped_set_span_update_font")
	@:argMeta(1, ":meta"("int64"))
	@:argMeta(3, ":meta"("int64"))
	public function _shaped_set_span_update_font(shaped:godot.RID, @:meta("int64") index:Int, fonts:Array<godot.RID>, @:meta("int64") size:Int, opentype_features:godot.Dictionary):Void;
	/**
		Returns the number of uniform text runs in the buffer.
	**/
	@:return_value_meta("int64")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(2198884583.)
	@:hash_compatibility(null)
	@:nativeName("_shaped_get_run_count")
	public function _shaped_get_run_count(shaped:godot.RID):Int;
	/**
		Returns the source text of the [param index] text run (in visual order).
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(1464764419)
	@:hash_compatibility(null)
	@:nativeName("_shaped_get_run_text")
	@:argMeta(1, ":meta"("int64"))
	public function _shaped_get_run_text(shaped:godot.RID, @:meta("int64") index:Int):String;
	/**
		Returns the source text range of the [param index] text run (in visual order).
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(4069534484.)
	@:hash_compatibility(null)
	@:nativeName("_shaped_get_run_range")
	@:argMeta(1, ":meta"("int64"))
	public function _shaped_get_run_range(shaped:godot.RID, @:meta("int64") index:Int):godot.Vector2i;
	/**
		Returns the glyph range of the [param index] text run (in visual order).
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(4069534484.)
	@:hash_compatibility(null)
	@:nativeName("_shaped_get_run_glyph_range")
	@:argMeta(1, ":meta"("int64"))
	public function _shaped_get_run_glyph_range(shaped:godot.RID, @:meta("int64") index:Int):godot.Vector2i;
	/**
		Returns the font RID of the [param index] text run (in visual order).
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(1066463050)
	@:hash_compatibility(null)
	@:nativeName("_shaped_get_run_font_rid")
	@:argMeta(1, ":meta"("int64"))
	public function _shaped_get_run_font_rid(shaped:godot.RID, @:meta("int64") index:Int):godot.RID;
	/**
		Returns the font size of the [param index] text run (in visual order).
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(1120910005)
	@:hash_compatibility(null)
	@:nativeName("_shaped_get_run_font_size")
	@:argMeta(1, ":meta"("int64"))
	public function _shaped_get_run_font_size(shaped:godot.RID, @:meta("int64") index:Int):Int;
	/**
		Returns the language of the [param index] text run (in visual order).
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(1464764419)
	@:hash_compatibility(null)
	@:nativeName("_shaped_get_run_language")
	@:argMeta(1, ":meta"("int64"))
	public function _shaped_get_run_language(shaped:godot.RID, @:meta("int64") index:Int):String;
	/**
		Returns the direction of the [param index] text run (in visual order).
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(2413896864.)
	@:hash_compatibility(null)
	@:nativeName("_shaped_get_run_direction")
	@:argMeta(1, ":meta"("int64"))
	public function _shaped_get_run_direction(shaped:godot.RID, @:meta("int64") index:Int):godot.TextServer_Direction;
	/**
		Returns the embedded object of the [param index] text run (in visual order).
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(4069510997.)
	@:hash_compatibility(null)
	@:nativeName("_shaped_get_run_object")
	@:argMeta(1, ":meta"("int64"))
	public function _shaped_get_run_object(shaped:godot.RID, @:meta("int64") index:Int):Dynamic;
	/**
		Returns text buffer for the substring of the text in the [param shaped] text buffer (including inline objects).
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(1937682086)
	@:hash_compatibility(null)
	@:nativeName("_shaped_text_substr")
	@:argMeta(1, ":meta"("int64"))
	@:argMeta(2, ":meta"("int64"))
	public function _shaped_text_substr(shaped:godot.RID, @:meta("int64") start:Int, @:meta("int64") length:Int):godot.RID;
	/**
		Returns the parent buffer from which the substring originates.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(3814569979.)
	@:hash_compatibility(null)
	@:nativeName("_shaped_text_get_parent")
	public function _shaped_text_get_parent(shaped:godot.RID):godot.RID;
	/**
		Adjusts text width to fit to specified width, returns new text width.
	**/
	@:return_value_meta("double")
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(1426448222)
	@:hash_compatibility(null)
	@:nativeName("_shaped_text_fit_to_width")
	@:argMeta(1, ":meta"("double"))
	public function _shaped_text_fit_to_width(shaped:godot.RID, @:meta("double") width:Float, justification_flags:godot.TextServer_JustificationFlag):Float;
	/**
		Aligns shaped text to the given tab-stops.
	**/
	@:return_value_meta("double")
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(1283669550)
	@:hash_compatibility(null)
	@:nativeName("_shaped_text_tab_align")
	public function _shaped_text_tab_align(shaped:godot.RID, tab_stops:godot.PackedFloat32Array):Float;
	/**
		Shapes buffer if it's not shaped. Returns [code]true[/code] if the string is shaped successfully.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(3521089500.)
	@:hash_compatibility(null)
	@:nativeName("_shaped_text_shape")
	public function _shaped_text_shape(shaped:godot.RID):Bool;
	/**
		Updates break points in the shaped text. This method is called by default implementation of text breaking functions.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(3521089500.)
	@:hash_compatibility(null)
	@:nativeName("_shaped_text_update_breaks")
	public function _shaped_text_update_breaks(shaped:godot.RID):Bool;
	/**
		Updates justification points in the shaped text. This method is called by default implementation of text justification functions.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(3521089500.)
	@:hash_compatibility(null)
	@:nativeName("_shaped_text_update_justification_ops")
	public function _shaped_text_update_justification_ops(shaped:godot.RID):Bool;
	/**
		Returns [code]true[/code] if buffer is successfully shaped.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(4155700596.)
	@:hash_compatibility(null)
	@:nativeName("_shaped_text_is_ready")
	public function _shaped_text_is_ready(shaped:godot.RID):Bool;
	/**
		Returns number of glyphs in the buffer.
	**/
	@:return_value_meta("int64")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(2198884583.)
	@:hash_compatibility(null)
	@:nativeName("_shaped_text_get_glyph_count")
	public function _shaped_text_get_glyph_count(shaped:godot.RID):Int;
	/**
		Returns substring buffer character range in the parent buffer.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(733700038)
	@:hash_compatibility(null)
	@:nativeName("_shaped_text_get_range")
	public function _shaped_text_get_range(shaped:godot.RID):godot.Vector2i;
	/**
		Breaks text to the lines and columns. Returns character ranges for each segment.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(1488467363)
	@:hash_compatibility(null)
	@:nativeName("_shaped_text_get_line_breaks_adv")
	@:argMeta(2, ":meta"("int64"))
	public function _shaped_text_get_line_breaks_adv(shaped:godot.RID, width:godot.PackedFloat32Array, @:meta("int64") start:Int, once:Bool, break_flags:godot.TextServer_LineBreakFlag):godot.PackedInt32Array;
	/**
		Breaks text to the lines and returns character ranges for each line.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(3131311977.)
	@:hash_compatibility(null)
	@:nativeName("_shaped_text_get_line_breaks")
	@:argMeta(1, ":meta"("double"))
	@:argMeta(2, ":meta"("int64"))
	public function _shaped_text_get_line_breaks(shaped:godot.RID, @:meta("double") width:Float, @:meta("int64") start:Int, break_flags:godot.TextServer_LineBreakFlag):godot.PackedInt32Array;
	/**
		Breaks text into words and returns array of character ranges. Use [param grapheme_flags] to set what characters are used for breaking.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(2423529412.)
	@:hash_compatibility(null)
	@:nativeName("_shaped_text_get_word_breaks")
	public function _shaped_text_get_word_breaks(shaped:godot.RID, grapheme_flags:godot.TextServer_GraphemeFlag, skip_grapheme_flags:godot.TextServer_GraphemeFlag):godot.PackedInt32Array;
	/**
		Returns the position of the overrun trim.
	**/
	@:return_value_meta("int64")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(2198884583.)
	@:hash_compatibility(null)
	@:nativeName("_shaped_text_get_trim_pos")
	public function _shaped_text_get_trim_pos(shaped:godot.RID):Int;
	/**
		Returns position of the ellipsis.
	**/
	@:return_value_meta("int64")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(2198884583.)
	@:hash_compatibility(null)
	@:nativeName("_shaped_text_get_ellipsis_pos")
	public function _shaped_text_get_ellipsis_pos(shaped:godot.RID):Int;
	/**
		Returns number of glyphs in the ellipsis.
	**/
	@:return_value_meta("int64")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(2198884583.)
	@:hash_compatibility(null)
	@:nativeName("_shaped_text_get_ellipsis_glyph_count")
	public function _shaped_text_get_ellipsis_glyph_count(shaped:godot.RID):Int;
	/**
		Trims text if it exceeds the given width.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(3364950921.)
	@:hash_compatibility(null)
	@:nativeName("_shaped_text_overrun_trim_to_width")
	@:argMeta(1, ":meta"("double"))
	public function _shaped_text_overrun_trim_to_width(shaped:godot.RID, @:meta("double") width:Float, trim_flags:godot.TextServer_TextOverrunFlag):Void;
	/**
		Returns array of inline objects.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(2684255073.)
	@:hash_compatibility(null)
	@:nativeName("_shaped_text_get_objects")
	public function _shaped_text_get_objects(shaped:godot.RID):GodotArray;
	/**
		Returns bounding rectangle of the inline object.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(447978354)
	@:hash_compatibility(null)
	@:nativeName("_shaped_text_get_object_rect")
	public function _shaped_text_get_object_rect(shaped:godot.RID, key:Dynamic):godot.Rect2;
	/**
		Returns the character range of the inline object.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(2524675647.)
	@:hash_compatibility(null)
	@:nativeName("_shaped_text_get_object_range")
	public function _shaped_text_get_object_range(shaped:godot.RID, key:Dynamic):godot.Vector2i;
	/**
		Returns the glyph index of the inline object.
	**/
	@:return_value_meta("int64")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(1260085030)
	@:hash_compatibility(null)
	@:nativeName("_shaped_text_get_object_glyph")
	public function _shaped_text_get_object_glyph(shaped:godot.RID, key:Dynamic):Int;
	/**
		Returns size of the text.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(2440833711.)
	@:hash_compatibility(null)
	@:nativeName("_shaped_text_get_size")
	public function _shaped_text_get_size(shaped:godot.RID):godot.Vector2;
	/**
		Returns the text ascent (number of pixels above the baseline for horizontal layout or to the left of baseline for vertical).
	**/
	@:return_value_meta("double")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(866169185)
	@:hash_compatibility(null)
	@:nativeName("_shaped_text_get_ascent")
	public function _shaped_text_get_ascent(shaped:godot.RID):Float;
	/**
		Returns the text descent (number of pixels below the baseline for horizontal layout or to the right of baseline for vertical).
	**/
	@:return_value_meta("double")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(866169185)
	@:hash_compatibility(null)
	@:nativeName("_shaped_text_get_descent")
	public function _shaped_text_get_descent(shaped:godot.RID):Float;
	/**
		Returns width (for horizontal layout) or height (for vertical) of the text.
	**/
	@:return_value_meta("double")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(866169185)
	@:hash_compatibility(null)
	@:nativeName("_shaped_text_get_width")
	public function _shaped_text_get_width(shaped:godot.RID):Float;
	/**
		Returns pixel offset of the underline below the baseline.
	**/
	@:return_value_meta("double")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(866169185)
	@:hash_compatibility(null)
	@:nativeName("_shaped_text_get_underline_position")
	public function _shaped_text_get_underline_position(shaped:godot.RID):Float;
	/**
		Returns thickness of the underline.
	**/
	@:return_value_meta("double")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(866169185)
	@:hash_compatibility(null)
	@:nativeName("_shaped_text_get_underline_thickness")
	public function _shaped_text_get_underline_thickness(shaped:godot.RID):Float;
	/**
		Returns dominant direction of in the range of text.
	**/
	@:return_value_meta("int64")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(2156738276.)
	@:hash_compatibility(null)
	@:nativeName("_shaped_text_get_dominant_direction_in_range")
	@:argMeta(1, ":meta"("int64"))
	@:argMeta(2, ":meta"("int64"))
	public function _shaped_text_get_dominant_direction_in_range(shaped:godot.RID, @:meta("int64") start:Int, @:meta("int64") end:Int):Int;
	/**
		Returns selection rectangles for the specified character range.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(3714187733.)
	@:hash_compatibility(null)
	@:nativeName("_shaped_text_get_selection")
	@:argMeta(1, ":meta"("int64"))
	@:argMeta(2, ":meta"("int64"))
	public function _shaped_text_get_selection(shaped:godot.RID, @:meta("int64") start:Int, @:meta("int64") end:Int):godot.PackedVector2Array;
	/**
		Returns grapheme index at the specified pixel offset at the baseline, or [code]-1[/code] if none is found.
	**/
	@:return_value_meta("int64")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(3149310417.)
	@:hash_compatibility(null)
	@:nativeName("_shaped_text_hit_test_grapheme")
	@:argMeta(1, ":meta"("double"))
	public function _shaped_text_hit_test_grapheme(shaped:godot.RID, @:meta("double") coord:Float):Int;
	/**
		Returns caret character offset at the specified pixel offset at the baseline. This function always returns a valid position.
	**/
	@:return_value_meta("int64")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(3149310417.)
	@:hash_compatibility(null)
	@:nativeName("_shaped_text_hit_test_position")
	@:argMeta(1, ":meta"("double"))
	public function _shaped_text_hit_test_position(shaped:godot.RID, @:meta("double") coord:Float):Int;
	/**
		Draw shaped text into a canvas item at a given position, with [param color]. [param pos] specifies the leftmost point of the baseline (for horizontal layout) or topmost point of the baseline (for vertical layout). If [param oversampling] is greater than zero, it is used as font oversampling factor, otherwise viewport oversampling settings are used.
	**/
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(2079930245)
	@:hash_compatibility([2453262187.])
	@:nativeName("_shaped_text_draw")
	@:argMeta(3, ":meta"("double"))
	@:argMeta(4, ":meta"("double"))
	@:argMeta(6, ":meta"("float"))
	public function _shaped_text_draw(shaped:godot.RID, canvas:godot.RID, pos:godot.Vector2, @:meta("double") clip_l:Float, @:meta("double") clip_r:Float, color:godot.Color, @:meta("float") oversampling:Float):Void;
	/**
		Draw the outline of the shaped text into a canvas item at a given position, with [param color]. [param pos] specifies the leftmost point of the baseline (for horizontal layout) or topmost point of the baseline (for vertical layout). If [param oversampling] is greater than zero, it is used as font oversampling factor, otherwise viewport oversampling settings are used.
	**/
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(601976754)
	@:hash_compatibility([1686767567])
	@:nativeName("_shaped_text_draw_outline")
	@:argMeta(3, ":meta"("double"))
	@:argMeta(4, ":meta"("double"))
	@:argMeta(5, ":meta"("int64"))
	@:argMeta(7, ":meta"("float"))
	public function _shaped_text_draw_outline(shaped:godot.RID, canvas:godot.RID, pos:godot.Vector2, @:meta("double") clip_l:Float, @:meta("double") clip_r:Float, @:meta("int64") outline_size:Int, color:godot.Color, @:meta("float") oversampling:Float):Void;
	/**
		Returns composite character's bounds as offsets from the start of the line.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(2546185844.)
	@:hash_compatibility(null)
	@:nativeName("_shaped_text_get_grapheme_bounds")
	@:argMeta(1, ":meta"("int64"))
	public function _shaped_text_get_grapheme_bounds(shaped:godot.RID, @:meta("int64") pos:Int):godot.Vector2;
	/**
		Returns grapheme end position closest to the [param pos].
	**/
	@:return_value_meta("int64")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(1120910005)
	@:hash_compatibility(null)
	@:nativeName("_shaped_text_next_grapheme_pos")
	@:argMeta(1, ":meta"("int64"))
	public function _shaped_text_next_grapheme_pos(shaped:godot.RID, @:meta("int64") pos:Int):Int;
	/**
		Returns grapheme start position closest to the [param pos].
	**/
	@:return_value_meta("int64")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(1120910005)
	@:hash_compatibility(null)
	@:nativeName("_shaped_text_prev_grapheme_pos")
	@:argMeta(1, ":meta"("int64"))
	public function _shaped_text_prev_grapheme_pos(shaped:godot.RID, @:meta("int64") pos:Int):Int;
	/**
		Returns array of the composite character boundaries.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(788230395)
	@:hash_compatibility(null)
	@:nativeName("_shaped_text_get_character_breaks")
	public function _shaped_text_get_character_breaks(shaped:godot.RID):godot.PackedInt32Array;
	/**
		Returns composite character end position closest to the [param pos].
	**/
	@:return_value_meta("int64")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(1120910005)
	@:hash_compatibility(null)
	@:nativeName("_shaped_text_next_character_pos")
	@:argMeta(1, ":meta"("int64"))
	public function _shaped_text_next_character_pos(shaped:godot.RID, @:meta("int64") pos:Int):Int;
	/**
		Returns composite character start position closest to the [param pos].
	**/
	@:return_value_meta("int64")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(1120910005)
	@:hash_compatibility(null)
	@:nativeName("_shaped_text_prev_character_pos")
	@:argMeta(1, ":meta"("int64"))
	public function _shaped_text_prev_character_pos(shaped:godot.RID, @:meta("int64") pos:Int):Int;
	/**
		Returns composite character position closest to the [param pos].
	**/
	@:return_value_meta("int64")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(1120910005)
	@:hash_compatibility(null)
	@:nativeName("_shaped_text_closest_character_pos")
	@:argMeta(1, ":meta"("int64"))
	public function _shaped_text_closest_character_pos(shaped:godot.RID, @:meta("int64") pos:Int):Int;
	/**
		Converts a number from Western Arabic (0..9) to the numeral system used in the given [param language].
		If [param language] is an empty string, the active locale will be used.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(315676799)
	@:hash_compatibility(null)
	@:nativeName("_format_number")
	public function _format_number(number:String, language:String):String;
	/**
		Converts [param number] from the numeral system used in the given [param language] to Western Arabic (0..9).
		If [param language] is an empty string, the active locale will be used.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(315676799)
	@:hash_compatibility(null)
	@:nativeName("_parse_number")
	public function _parse_number(number:String, language:String):String;
	/**
		Returns percent sign used in the given [param language].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(3135753539.)
	@:hash_compatibility(null)
	@:nativeName("_percent_sign")
	public function _percent_sign(language:String):String;
	/**
		Strips diacritics from the string.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(3135753539.)
	@:hash_compatibility(null)
	@:nativeName("_strip_diacritics")
	public function _strip_diacritics(string:String):String;
	/**
		Returns [code]true[/code] if [param string] is a valid identifier.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(3927539163.)
	@:hash_compatibility(null)
	@:nativeName("_is_valid_identifier")
	public function _is_valid_identifier(string:String):Bool;
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(1116898809)
	@:hash_compatibility(null)
	@:nativeName("_is_valid_letter")
	@:argMeta(0, ":meta"("uint64"))
	public function _is_valid_letter(@:meta("uint64") unicode:Int):Bool;
	/**
		Returns an array of the word break boundaries. Elements in the returned array are the offsets of the start and end of words. Therefore the length of the array is always even.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(3658450588.)
	@:hash_compatibility(null)
	@:nativeName("_string_get_word_breaks")
	@:argMeta(2, ":meta"("int64"))
	public function _string_get_word_breaks(string:String, language:String, @:meta("int64") chars_per_line:Int):godot.PackedInt32Array;
	/**
		Returns array of the composite character boundaries.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(2509056759.)
	@:hash_compatibility(null)
	@:nativeName("_string_get_character_breaks")
	public function _string_get_character_breaks(string:String, language:String):godot.PackedInt32Array;
	/**
		Returns index of the first string in [param dict] which is visually confusable with the [param string], or [code]-1[/code] if none is found.
	**/
	@:return_value_meta("int64")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(1433197768)
	@:hash_compatibility(null)
	@:nativeName("_is_confusable")
	public function _is_confusable(string:String, dict:godot.PackedStringArray):Int;
	/**
		Returns [code]true[/code] if [param string] is likely to be an attempt at confusing the reader.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(3927539163.)
	@:hash_compatibility(null)
	@:nativeName("_spoof_check")
	public function _spoof_check(string:String):Bool;
	/**
		Returns the string converted to [code]UPPERCASE[/code].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(315676799)
	@:hash_compatibility(null)
	@:nativeName("_string_to_upper")
	public function _string_to_upper(string:String, language:String):String;
	/**
		Returns the string converted to [code]lowercase[/code].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(315676799)
	@:hash_compatibility(null)
	@:nativeName("_string_to_lower")
	public function _string_to_lower(string:String, language:String):String;
	/**
		Returns the string converted to [code]Title Case[/code].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(315676799)
	@:hash_compatibility(null)
	@:nativeName("_string_to_title")
	public function _string_to_title(string:String, language:String):String;
	/**
		Default implementation of the BiDi algorithm override function.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(3310685015.)
	@:hash_compatibility(null)
	@:nativeName("_parse_structured_text")
	public function _parse_structured_text(parser_type:godot.TextServer_StructuredTextParser, args:GodotArray, text:String):Array<godot.Vector3i>;
	/**
		This method is called before text server is unregistered.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("_cleanup")
	public function _cleanup():Void;
}