/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	An automatically scalable [Texture2D] based on an SVG image. [DPITexture]s are used to automatically re-rasterize icons and other texture based UI theme elements to match viewport scale and font oversampling. See also [member ProjectSettings.display/window/stretch/mode] ("canvas_items" mode) and [member Viewport.oversampling_override].
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(true) @:is_instantiable(true) @:api_type("core") @:is_resource(true) @:is_node(false) extern class DPITexture extends godot.Texture2D {
	public function new();
#if use_properties
	/**
		If [code]true[/code], puts pixels of the same surrounding color in transition from transparent to opaque areas. For textures displayed with bilinear filtering, this helps to reduce the outline effect when exporting images from an image editor.
	**/
	@:index(null)
	@:getter("get_fix_alpha_border")
	@:setter("set_fix_alpha_border")
	public var fix_alpha_border(get, set) : Bool;
#else

	/**
		If [code]true[/code], puts pixels of the same surrounding color in transition from transparent to opaque areas. For textures displayed with bilinear filtering, this helps to reduce the outline effect when exporting images from an image editor.
	**/
	@:index(null)
	@:getter("get_fix_alpha_border")
	@:setter("set_fix_alpha_border")
	public var fix_alpha_border : Bool;
#end
#if use_properties
	/**
		An alternative to fixing darkened borders with [member fix_alpha_border] is to use premultiplied alpha. By enabling this option, the texture will be converted to this format. A premultiplied alpha texture requires specific materials to be displayed correctly:
		- In 2D, a [CanvasItemMaterial] will need to be created and configured to use the [constant CanvasItemMaterial.BLEND_MODE_PREMULT_ALPHA] blend mode on [CanvasItem]s that use this texture. In custom [code]canvas_item[/code] shaders, [code]render_mode blend_premul_alpha;[/code] should be used.
		- In 3D, a [BaseMaterial3D] will need to be created and configured to use the [constant BaseMaterial3D.BLEND_MODE_PREMULT_ALPHA] blend mode on materials that use this texture. In custom [code]spatial[/code] shaders, [code]render_mode blend_premul_alpha;[/code] should be used.
	**/
	@:index(null)
	@:getter("get_premult_alpha")
	@:setter("set_premult_alpha")
	public var premult_alpha(get, set) : Bool;
#else

	/**
		An alternative to fixing darkened borders with [member fix_alpha_border] is to use premultiplied alpha. By enabling this option, the texture will be converted to this format. A premultiplied alpha texture requires specific materials to be displayed correctly:
		- In 2D, a [CanvasItemMaterial] will need to be created and configured to use the [constant CanvasItemMaterial.BLEND_MODE_PREMULT_ALPHA] blend mode on [CanvasItem]s that use this texture. In custom [code]canvas_item[/code] shaders, [code]render_mode blend_premul_alpha;[/code] should be used.
		- In 3D, a [BaseMaterial3D] will need to be created and configured to use the [constant BaseMaterial3D.BLEND_MODE_PREMULT_ALPHA] blend mode on materials that use this texture. In custom [code]spatial[/code] shaders, [code]render_mode blend_premul_alpha;[/code] should be used.
	**/
	@:index(null)
	@:getter("get_premult_alpha")
	@:setter("set_premult_alpha")
	public var premult_alpha : Bool;
#end
#if use_properties
	/**
		Texture scale. [code]1.0[/code] is the original SVG size. Higher values result in a larger image.
	**/
	@:index(null)
	@:getter("get_base_scale")
	@:setter("set_base_scale")
	public var base_scale(get, set) : Float;
#else

	/**
		Texture scale. [code]1.0[/code] is the original SVG size. Higher values result in a larger image.
	**/
	@:index(null)
	@:getter("get_base_scale")
	@:setter("set_base_scale")
	public var base_scale : Float;
#end
#if use_properties
	/**
		Overrides texture saturation.
	**/
	@:index(null)
	@:getter("get_saturation")
	@:setter("set_saturation")
	public var saturation(get, set) : Float;
#else

	/**
		Overrides texture saturation.
	**/
	@:index(null)
	@:getter("get_saturation")
	@:setter("set_saturation")
	public var saturation : Float;
#end
#if !use_properties
	/**
		If set, remaps texture colors according to [Color]-[Color] map.
	**/
	@:index(null)
	@:getter("get_color_map")
	@:setter("set_color_map")
	public var color_map : godot.typeddictionary::Color;Color;
#end
	/**
		Creates a new [DPITexture] and initializes it by allocating and setting the SVG data to [param source].
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(true)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(755140520)
	@:hash_compatibility(null)
	@:nativeName("create_from_string")
	@:argMeta(1, ":meta"("float"))
	@:argMeta(1, ":default_value"("1.0"))
	#if gdscript @:argMeta(1, ":noNullPad"("1.0")) #end
	@:argMeta(2, ":meta"("float"))
	@:argMeta(2, ":default_value"("1.0"))
	#if gdscript @:argMeta(2, ":noNullPad"("1.0")) #end
	@:argMeta(3, ":default_value"("{}"))
	#if gdscript @:argMeta(3, ":noNullPad"("{}")) #end
	public static function create_from_string(source:String, @:meta("float") @:default_value("1.0") #if gdscript @:noNullPad("1.0") #end scale:Float = 1., @:meta("float") @:default_value("1.0") #if gdscript @:noNullPad("1.0") #end saturation:Float = 1., @:default_value("{}") #if gdscript @:noNullPad("{}") #end ?color_map:godot.Dictionary):godot.DPITexture;
	/**
		Sets this SVG texture's source code.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(83702148)
	@:hash_compatibility(null)
	@:nativeName("set_source")
	public function set_source(source:String):Void;
	/**
		Returns this SVG texture's source code.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(201670096)
	@:hash_compatibility(null)
	@:nativeName("get_source")
	public function get_source():String;
#if use_properties
	public extern inline function set_fix_alpha_border(v: Bool): Bool {
		set_fix_alpha_border_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_fix_alpha_border")
	@:native("set_fix_alpha_border")
	public function set_fix_alpha_border_impl(fix_alpha_border:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_fix_alpha_border")
	public function set_fix_alpha_border(fix_alpha_border:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("get_fix_alpha_border")
	public function get_fix_alpha_border():Bool;
#if use_properties
	public extern inline function set_premult_alpha(v: Bool): Bool {
		set_premult_alpha_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_premult_alpha")
	@:native("set_premult_alpha")
	public function set_premult_alpha_impl(premult_alpha:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_premult_alpha")
	public function set_premult_alpha(premult_alpha:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("get_premult_alpha")
	public function get_premult_alpha():Bool;
#if use_properties
	public extern inline function set_base_scale(v: Float): Float {
		set_base_scale_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_base_scale")
	@:native("set_base_scale")
	@:argMeta(0, ":meta"("float"))
	public function set_base_scale_impl(@:meta("float") base_scale:Float):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_base_scale")
	@:argMeta(0, ":meta"("float"))
	public function set_base_scale(@:meta("float") base_scale:Float):Void;

#end
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1740695150)
	@:hash_compatibility(null)
	@:nativeName("get_base_scale")
	public function get_base_scale():Float;
#if use_properties
	public extern inline function set_saturation(v: Float): Float {
		set_saturation_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_saturation")
	@:native("set_saturation")
	@:argMeta(0, ":meta"("float"))
	public function set_saturation_impl(@:meta("float") saturation:Float):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_saturation")
	@:argMeta(0, ":meta"("float"))
	public function set_saturation(@:meta("float") saturation:Float):Void;

#end
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1740695150)
	@:hash_compatibility(null)
	@:nativeName("get_saturation")
	public function get_saturation():Float;
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4155329257.)
	@:hash_compatibility(null)
	@:nativeName("set_color_map")
	public function set_color_map(color_map:godot.Dictionary):Void;
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3102165223.)
	@:hash_compatibility(null)
	@:nativeName("get_color_map")
	public function get_color_map():godot.Dictionary;
	/**
		Resizes the texture to the specified dimensions.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1130785943)
	@:hash_compatibility(null)
	@:nativeName("set_size_override")
	public function set_size_override(size:godot.Vector2i):Void;
	/**
		Returns the [RID] of the texture rasterized to match the oversampling of the currently drawn canvas item.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2944877500.)
	@:hash_compatibility(null)
	@:nativeName("get_scaled_rid")
	public function get_scaled_rid():godot.RID;
}