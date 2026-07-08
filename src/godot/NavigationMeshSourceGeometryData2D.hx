/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	Container for parsed source geometry data used in navigation mesh baking.
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(true) @:is_instantiable(true) @:api_type("core") @:is_resource(true) @:is_node(false) extern class NavigationMeshSourceGeometryData2D extends godot.Resource {
	public function new();
#if !use_properties
	@:index(null)
	@:getter("get_traversable_outlines")
	@:setter("set_traversable_outlines")
	public var traversable_outlines : GodotArray;
#end
#if !use_properties
	@:index(null)
	@:getter("get_obstruction_outlines")
	@:setter("set_obstruction_outlines")
	public var obstruction_outlines : GodotArray;
#end
#if use_properties
	@:index(null)
	@:getter("get_projected_obstructions")
	@:setter("set_projected_obstructions")
	@:reassignOnSubfieldEdit(set_projected_obstructions_impl)
	public var projected_obstructions(get, set) : GodotArray;
#else

	@:index(null)
	@:getter("get_projected_obstructions")
	@:setter("set_projected_obstructions")
	public var projected_obstructions : GodotArray;
#end
	/**
		Clears the internal data.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("clear")
	public function clear():Void;
	/**
		Returns [code]true[/code] when parsed source geometry data exists.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2240911060.)
	@:hash_compatibility(null)
	@:nativeName("has_data")
	public function has_data():Bool;
	/**
		Sets all the traversable area outlines arrays.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(381264803)
	@:hash_compatibility(null)
	@:nativeName("set_traversable_outlines")
	public function set_traversable_outlines(traversable_outlines:Array<godot.PackedVector2Array>):Void;
	/**
		Returns all the traversable area outlines arrays.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3995934104.)
	@:hash_compatibility(null)
	@:nativeName("get_traversable_outlines")
	public function get_traversable_outlines():Array<godot.PackedVector2Array>;
	/**
		Sets all the obstructed area outlines arrays.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(381264803)
	@:hash_compatibility(null)
	@:nativeName("set_obstruction_outlines")
	public function set_obstruction_outlines(obstruction_outlines:Array<godot.PackedVector2Array>):Void;
	/**
		Returns all the obstructed area outlines arrays.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3995934104.)
	@:hash_compatibility(null)
	@:nativeName("get_obstruction_outlines")
	public function get_obstruction_outlines():Array<godot.PackedVector2Array>;
	/**
		Appends another array of [param traversable_outlines] at the end of the existing traversable outlines array.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(381264803)
	@:hash_compatibility(null)
	@:nativeName("append_traversable_outlines")
	public function append_traversable_outlines(traversable_outlines:Array<godot.PackedVector2Array>):Void;
	/**
		Appends another array of [param obstruction_outlines] at the end of the existing obstruction outlines array.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(381264803)
	@:hash_compatibility(null)
	@:nativeName("append_obstruction_outlines")
	public function append_obstruction_outlines(obstruction_outlines:Array<godot.PackedVector2Array>):Void;
	/**
		Adds the outline points of a shape as traversable area.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1509147220)
	@:hash_compatibility(null)
	@:nativeName("add_traversable_outline")
	public function add_traversable_outline(shape_outline:godot.PackedVector2Array):Void;
	/**
		Adds the outline points of a shape as obstructed area.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1509147220)
	@:hash_compatibility(null)
	@:nativeName("add_obstruction_outline")
	public function add_obstruction_outline(shape_outline:godot.PackedVector2Array):Void;
	/**
		Adds the geometry data of another [NavigationMeshSourceGeometryData2D] to the navigation mesh baking data.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(742424872)
	@:hash_compatibility(null)
	@:nativeName("merge")
	public function merge(other_geometry:godot.NavigationMeshSourceGeometryData2D):Void;
	/**
		Adds a projected obstruction shape to the source geometry. If [param carve] is [code]true[/code] the carved shape will not be affected by additional offsets (e.g. agent radius) of the navigation mesh baking process.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3882407395.)
	@:hash_compatibility(null)
	@:nativeName("add_projected_obstruction")
	public function add_projected_obstruction(vertices:godot.PackedVector2Array, carve:Bool):Void;
	/**
		Clears all projected obstructions.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("clear_projected_obstructions")
	public function clear_projected_obstructions():Void;
#if use_properties
	public extern inline function set_projected_obstructions(v: GodotArray): GodotArray {
		set_projected_obstructions_impl(cast v);
		return v;
	}

	/**
		Sets the projected obstructions with an Array of Dictionaries with the following key value pairs:
		[codeblocks]
		[gdscript]
		"vertices" : PackedFloat32Array
		"carve" : bool
		[/gdscript]
		[/codeblocks]
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(381264803)
	@:hash_compatibility(null)
	@:nativeName("set_projected_obstructions")
	@:native("set_projected_obstructions")
	public function set_projected_obstructions_impl(projected_obstructions:GodotArray):Void;

#else

	/**
		Sets the projected obstructions with an Array of Dictionaries with the following key value pairs:
		[codeblocks]
		[gdscript]
		"vertices" : PackedFloat32Array
		"carve" : bool
		[/gdscript]
		[/codeblocks]
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(381264803)
	@:hash_compatibility(null)
	@:nativeName("set_projected_obstructions")
	public function set_projected_obstructions(projected_obstructions:GodotArray):Void;

#end
	/**
		Returns the projected obstructions as an [Array] of dictionaries. Each [Dictionary] contains the following entries:
		- [code]vertices[/code] - A [PackedFloat32Array] that defines the outline points of the projected shape.
		- [code]carve[/code] - A [bool] that defines how the projected shape affects the navigation mesh baking. If [code]true[/code] the projected shape will not be affected by addition offsets, e.g. agent radius.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3995934104.)
	@:hash_compatibility(null)
	@:nativeName("get_projected_obstructions")
	public function get_projected_obstructions():GodotArray;
	/**
		Returns an axis-aligned bounding box that covers all the stored geometry data. The bounds are calculated when calling this function with the result cached until further geometry changes are made.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3248174)
	@:hash_compatibility(null)
	@:nativeName("get_bounds")
	public function get_bounds():godot.Rect2;
}