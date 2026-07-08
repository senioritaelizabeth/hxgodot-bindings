/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	The [ColorPalette] resource is designed to store and manage a collection of colors. This resource is useful in scenarios where a predefined set of colors is required, such as for creating themes, designing user interfaces, or managing game assets. The built-in [ColorPicker] control can also make use of [ColorPalette] without additional code.
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(true) @:is_instantiable(true) @:api_type("core") @:is_resource(true) @:is_node(false) extern class ColorPalette extends godot.Resource {
	public function new();
#if use_properties
	/**
		A [PackedColorArray] containing the colors in the palette.
	**/
	@:index(null)
	@:getter("get_colors")
	@:setter("set_colors")
	@:reassignOnSubfieldEdit(set_colors_impl)
	public var colors(get, set) : godot.PackedColorArray;
#else

	/**
		A [PackedColorArray] containing the colors in the palette.
	**/
	@:index(null)
	@:getter("get_colors")
	@:setter("set_colors")
	public var colors : godot.PackedColorArray;
#end
#if use_properties
	public extern inline function set_colors(v: godot.PackedColorArray): godot.PackedColorArray {
		set_colors_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3546319833.)
	@:hash_compatibility(null)
	@:nativeName("set_colors")
	@:native("set_colors")
	public function set_colors_impl(colors:godot.PackedColorArray):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3546319833.)
	@:hash_compatibility(null)
	@:nativeName("set_colors")
	public function set_colors(colors:godot.PackedColorArray):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1392750486)
	@:hash_compatibility(null)
	@:nativeName("get_colors")
	public function get_colors():godot.PackedColorArray;
}