/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	This resource describes a mathematical curve by defining a set of points and tangents at each point. By default, it ranges between [code]0[/code] and [code]1[/code] on the X and Y axes, but these ranges can be changed.
	Please note that many resources and nodes assume they are given [i]unit curves[/i]. A unit curve is a curve whose domain (the X axis) is between [code]0[/code] and [code]1[/code]. Some examples of unit curve usage are [member CPUParticles2D.angle_curve] and [member Line2D.width_curve].
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(true) @:is_instantiable(true) @:api_type("core") @:is_resource(true) @:is_node(false) extern class Curve extends godot.Resource {
	public function new();
#if use_properties
	/**
		The minimum domain (x-coordinate) that points can have.
	**/
	@:index(null)
	@:getter("get_min_domain")
	@:setter("set_min_domain")
	public var min_domain(get, set) : Float;
#else

	/**
		The minimum domain (x-coordinate) that points can have.
	**/
	@:index(null)
	@:getter("get_min_domain")
	@:setter("set_min_domain")
	public var min_domain : Float;
#end
#if use_properties
	/**
		The maximum domain (x-coordinate) that points can have.
	**/
	@:index(null)
	@:getter("get_max_domain")
	@:setter("set_max_domain")
	public var max_domain(get, set) : Float;
#else

	/**
		The maximum domain (x-coordinate) that points can have.
	**/
	@:index(null)
	@:getter("get_max_domain")
	@:setter("set_max_domain")
	public var max_domain : Float;
#end
#if use_properties
	/**
		The minimum value (y-coordinate) that points can have. Tangents can cause lower values between points.
	**/
	@:index(null)
	@:getter("get_min_value")
	@:setter("set_min_value")
	public var min_value(get, set) : Float;
#else

	/**
		The minimum value (y-coordinate) that points can have. Tangents can cause lower values between points.
	**/
	@:index(null)
	@:getter("get_min_value")
	@:setter("set_min_value")
	public var min_value : Float;
#end
#if use_properties
	/**
		The maximum value (y-coordinate) that points can have. Tangents can cause higher values between points.
	**/
	@:index(null)
	@:getter("get_max_value")
	@:setter("set_max_value")
	public var max_value(get, set) : Float;
#else

	/**
		The maximum value (y-coordinate) that points can have. Tangents can cause higher values between points.
	**/
	@:index(null)
	@:getter("get_max_value")
	@:setter("set_max_value")
	public var max_value : Float;
#end
#if use_properties
	/**
		The number of points to include in the baked (i.e. cached) curve data.
	**/
	@:index(null)
	@:getter("get_bake_resolution")
	@:setter("set_bake_resolution")
	public var bake_resolution(get, set) : Int;
#else

	/**
		The number of points to include in the baked (i.e. cached) curve data.
	**/
	@:index(null)
	@:getter("get_bake_resolution")
	@:setter("set_bake_resolution")
	public var bake_resolution : Int;
#end
#if use_properties
	/**
		The number of points describing the curve.
	**/
	@:index(null)
	@:getter("get_point_count")
	@:setter("set_point_count")
	public var point_count(get, set) : Int;
#else

	/**
		The number of points describing the curve.
	**/
	@:index(null)
	@:getter("get_point_count")
	@:setter("set_point_count")
	public var point_count : Int;
#end
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_point_count")
	public function get_point_count():Int;
#if use_properties
	public extern inline function set_point_count(v: Int): Int {
		set_point_count_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_point_count")
	@:native("set_point_count")
	@:argMeta(0, ":meta"("int32"))
	public function set_point_count_impl(@:meta("int32") count:Int):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_point_count")
	@:argMeta(0, ":meta"("int32"))
	public function set_point_count(@:meta("int32") count:Int):Void;

#end
	/**
		Adds a point to the curve. For each side, if the [code]*_mode[/code] is [constant TANGENT_LINEAR], the [code]*_tangent[/code] angle (in degrees) uses the slope of the curve halfway to the adjacent point. Allows custom assignments to the [code]*_tangent[/code] angle if [code]*_mode[/code] is set to [constant TANGENT_FREE].
	**/
	@:return_value_meta("int32")
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(434072736)
	@:hash_compatibility([2766148617.])
	@:nativeName("add_point")
	@:argMeta(1, ":meta"("float"))
	@:argMeta(1, ":default_value"("0"))
	#if gdscript @:argMeta(1, ":noNullPad"("0")) #end
	@:argMeta(2, ":meta"("float"))
	@:argMeta(2, ":default_value"("0"))
	#if gdscript @:argMeta(2, ":noNullPad"("0")) #end
	@:argMeta(3, ":default_value"("Curve.TangentMode.TANGENT_FREE"))
	#if gdscript @:argMeta(3, ":noNullPad"("Curve.TangentMode.TANGENT_FREE")) #end
	@:argMeta(4, ":default_value"("Curve.TangentMode.TANGENT_FREE"))
	#if gdscript @:argMeta(4, ":noNullPad"("Curve.TangentMode.TANGENT_FREE")) #end
	public function add_point(position:godot.Vector2, @:meta("float") @:default_value("0") #if gdscript @:noNullPad("0") #end left_tangent:Float = 0., @:meta("float") @:default_value("0") #if gdscript @:noNullPad("0") #end right_tangent:Float = 0., @:default_value("Curve.TangentMode.TANGENT_FREE") #if gdscript @:noNullPad("Curve.TangentMode.TANGENT_FREE") #end left_mode:godot.Curve_TangentMode = godot.Curve_TangentMode.TANGENT_FREE, @:default_value("Curve.TangentMode.TANGENT_FREE") #if gdscript @:noNullPad("Curve.TangentMode.TANGENT_FREE") #end right_mode:godot.Curve_TangentMode = godot.Curve_TangentMode.TANGENT_FREE):Int;
	/**
		Removes the point at [param index] from the curve.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("remove_point")
	@:argMeta(0, ":meta"("int32"))
	public function remove_point(@:meta("int32") index:Int):Void;
	/**
		Removes all points from the curve.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("clear_points")
	public function clear_points():Void;
	/**
		Returns the curve coordinates for the point at [param index].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2299179447.)
	@:hash_compatibility(null)
	@:nativeName("get_point_position")
	@:argMeta(0, ":meta"("int32"))
	public function get_point_position(@:meta("int32") index:Int):godot.Vector2;
	/**
		Assigns the vertical position [param y] to the point at [param index].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1602489585)
	@:hash_compatibility(null)
	@:nativeName("set_point_value")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("float"))
	public function set_point_value(@:meta("int32") index:Int, @:meta("float") y:Float):Void;
	/**
		Assigns the horizontal position [param offset] to the point at [param index].
	**/
	@:return_value_meta("int32")
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3780573764.)
	@:hash_compatibility(null)
	@:nativeName("set_point_offset")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("float"))
	public function set_point_offset(@:meta("int32") index:Int, @:meta("float") offset:Float):Int;
	/**
		Returns the Y value for the point that would exist at the X position [param offset] along the curve.
	**/
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3919130443.)
	@:hash_compatibility(null)
	@:nativeName("sample")
	@:argMeta(0, ":meta"("float"))
	public function sample(@:meta("float") offset:Float):Float;
	/**
		Returns the Y value for the point that would exist at the X position [param offset] along the curve using the baked cache. Bakes the curve's points if not already baked.
	**/
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3919130443.)
	@:hash_compatibility(null)
	@:nativeName("sample_baked")
	@:argMeta(0, ":meta"("float"))
	public function sample_baked(@:meta("float") offset:Float):Float;
	/**
		Returns the left tangent angle (in degrees) for the point at [param index].
	**/
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2339986948.)
	@:hash_compatibility(null)
	@:nativeName("get_point_left_tangent")
	@:argMeta(0, ":meta"("int32"))
	public function get_point_left_tangent(@:meta("int32") index:Int):Float;
	/**
		Returns the right tangent angle (in degrees) for the point at [param index].
	**/
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2339986948.)
	@:hash_compatibility(null)
	@:nativeName("get_point_right_tangent")
	@:argMeta(0, ":meta"("int32"))
	public function get_point_right_tangent(@:meta("int32") index:Int):Float;
	/**
		Returns the left [enum TangentMode] for the point at [param index].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(426950354)
	@:hash_compatibility(null)
	@:nativeName("get_point_left_mode")
	@:argMeta(0, ":meta"("int32"))
	public function get_point_left_mode(@:meta("int32") index:Int):godot.Curve_TangentMode;
	/**
		Returns the right [enum TangentMode] for the point at [param index].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(426950354)
	@:hash_compatibility(null)
	@:nativeName("get_point_right_mode")
	@:argMeta(0, ":meta"("int32"))
	public function get_point_right_mode(@:meta("int32") index:Int):godot.Curve_TangentMode;
	/**
		Sets the left tangent angle for the point at [param index] to [param tangent].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1602489585)
	@:hash_compatibility(null)
	@:nativeName("set_point_left_tangent")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("float"))
	public function set_point_left_tangent(@:meta("int32") index:Int, @:meta("float") tangent:Float):Void;
	/**
		Sets the right tangent angle for the point at [param index] to [param tangent].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1602489585)
	@:hash_compatibility(null)
	@:nativeName("set_point_right_tangent")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("float"))
	public function set_point_right_tangent(@:meta("int32") index:Int, @:meta("float") tangent:Float):Void;
	/**
		Sets the left [enum TangentMode] for the point at [param index] to [param mode].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1217242874)
	@:hash_compatibility(null)
	@:nativeName("set_point_left_mode")
	@:argMeta(0, ":meta"("int32"))
	public function set_point_left_mode(@:meta("int32") index:Int, mode:godot.Curve_TangentMode):Void;
	/**
		Sets the right [enum TangentMode] for the point at [param index] to [param mode].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1217242874)
	@:hash_compatibility(null)
	@:nativeName("set_point_right_mode")
	@:argMeta(0, ":meta"("int32"))
	public function set_point_right_mode(@:meta("int32") index:Int, mode:godot.Curve_TangentMode):Void;
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1740695150)
	@:hash_compatibility(null)
	@:nativeName("get_min_value")
	public function get_min_value():Float;
#if use_properties
	public extern inline function set_min_value(v: Float): Float {
		set_min_value_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_min_value")
	@:native("set_min_value")
	@:argMeta(0, ":meta"("float"))
	public function set_min_value_impl(@:meta("float") min:Float):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_min_value")
	@:argMeta(0, ":meta"("float"))
	public function set_min_value(@:meta("float") min:Float):Void;

#end
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1740695150)
	@:hash_compatibility(null)
	@:nativeName("get_max_value")
	public function get_max_value():Float;
#if use_properties
	public extern inline function set_max_value(v: Float): Float {
		set_max_value_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_max_value")
	@:native("set_max_value")
	@:argMeta(0, ":meta"("float"))
	public function set_max_value_impl(@:meta("float") max:Float):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_max_value")
	@:argMeta(0, ":meta"("float"))
	public function set_max_value(@:meta("float") max:Float):Void;

#end
	/**
		Returns the difference between [member min_value] and [member max_value].
	**/
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1740695150)
	@:hash_compatibility(null)
	@:nativeName("get_value_range")
	public function get_value_range():Float;
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1740695150)
	@:hash_compatibility(null)
	@:nativeName("get_min_domain")
	public function get_min_domain():Float;
#if use_properties
	public extern inline function set_min_domain(v: Float): Float {
		set_min_domain_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_min_domain")
	@:native("set_min_domain")
	@:argMeta(0, ":meta"("float"))
	public function set_min_domain_impl(@:meta("float") min:Float):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_min_domain")
	@:argMeta(0, ":meta"("float"))
	public function set_min_domain(@:meta("float") min:Float):Void;

#end
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1740695150)
	@:hash_compatibility(null)
	@:nativeName("get_max_domain")
	public function get_max_domain():Float;
#if use_properties
	public extern inline function set_max_domain(v: Float): Float {
		set_max_domain_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_max_domain")
	@:native("set_max_domain")
	@:argMeta(0, ":meta"("float"))
	public function set_max_domain_impl(@:meta("float") max:Float):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_max_domain")
	@:argMeta(0, ":meta"("float"))
	public function set_max_domain(@:meta("float") max:Float):Void;

#end
	/**
		Returns the difference between [member min_domain] and [member max_domain].
	**/
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1740695150)
	@:hash_compatibility(null)
	@:nativeName("get_domain_range")
	public function get_domain_range():Float;
	/**
		Removes duplicate points, i.e. points that are less than 0.00001 units (engine epsilon value) away from their neighbor on the curve.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("clean_dupes")
	public function clean_dupes():Void;
	/**
		Recomputes the baked cache of points for the curve.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("bake")
	public function bake():Void;
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_bake_resolution")
	public function get_bake_resolution():Int;
#if use_properties
	public extern inline function set_bake_resolution(v: Int): Int {
		set_bake_resolution_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_bake_resolution")
	@:native("set_bake_resolution")
	@:argMeta(0, ":meta"("int32"))
	public function set_bake_resolution_impl(@:meta("int32") resolution:Int):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_bake_resolution")
	@:argMeta(0, ":meta"("int32"))
	public function set_bake_resolution(@:meta("int32") resolution:Int):Void;

#end
	/**
		Emitted when [member max_value] or [member min_value] is changed.
	**/
	@:signal
	@:nativeName("range_changed")
	public var range_changed : godot.Signal;
	/**
		Emitted when [member max_domain] or [member min_domain] is changed.
	**/
	@:signal
	@:nativeName("domain_changed")
	public var domain_changed : godot.Signal;
}