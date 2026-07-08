/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	An OpenXR composition layer that allows rendering a [SubViewport] on an internal slice of a sphere.
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(false) @:is_instantiable(true) @:api_type("core") @:is_resource(false) @:is_node(true) extern class OpenXRCompositionLayerEquirect extends godot.OpenXRCompositionLayer {
	public function new();
#if use_properties
	/**
		The radius of the sphere.
	**/
	@:index(null)
	@:getter("get_radius")
	@:setter("set_radius")
	public var radius(get, set) : Float;
#else

	/**
		The radius of the sphere.
	**/
	@:index(null)
	@:getter("get_radius")
	@:setter("set_radius")
	public var radius : Float;
#end
#if use_properties
	/**
		The central horizontal angle of the sphere. Used to set the width.
	**/
	@:index(null)
	@:getter("get_central_horizontal_angle")
	@:setter("set_central_horizontal_angle")
	public var central_horizontal_angle(get, set) : Float;
#else

	/**
		The central horizontal angle of the sphere. Used to set the width.
	**/
	@:index(null)
	@:getter("get_central_horizontal_angle")
	@:setter("set_central_horizontal_angle")
	public var central_horizontal_angle : Float;
#end
#if use_properties
	/**
		The upper vertical angle of the sphere. Used (together with [member lower_vertical_angle]) to set the height.
	**/
	@:index(null)
	@:getter("get_upper_vertical_angle")
	@:setter("set_upper_vertical_angle")
	public var upper_vertical_angle(get, set) : Float;
#else

	/**
		The upper vertical angle of the sphere. Used (together with [member lower_vertical_angle]) to set the height.
	**/
	@:index(null)
	@:getter("get_upper_vertical_angle")
	@:setter("set_upper_vertical_angle")
	public var upper_vertical_angle : Float;
#end
#if use_properties
	/**
		The lower vertical angle of the sphere. Used (together with [member upper_vertical_angle]) to set the height.
	**/
	@:index(null)
	@:getter("get_lower_vertical_angle")
	@:setter("set_lower_vertical_angle")
	public var lower_vertical_angle(get, set) : Float;
#else

	/**
		The lower vertical angle of the sphere. Used (together with [member upper_vertical_angle]) to set the height.
	**/
	@:index(null)
	@:getter("get_lower_vertical_angle")
	@:setter("set_lower_vertical_angle")
	public var lower_vertical_angle : Float;
#end
#if use_properties
	/**
		The number of segments to use in the fallback mesh.
	**/
	@:index(null)
	@:getter("get_fallback_segments")
	@:setter("set_fallback_segments")
	public var fallback_segments(get, set) : Int;
#else

	/**
		The number of segments to use in the fallback mesh.
	**/
	@:index(null)
	@:getter("get_fallback_segments")
	@:setter("set_fallback_segments")
	public var fallback_segments : Int;
#end
#if use_properties
	public extern inline function set_radius(v: Float): Float {
		set_radius_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_radius")
	@:native("set_radius")
	@:argMeta(0, ":meta"("float"))
	public function set_radius_impl(@:meta("float") radius:Float):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_radius")
	@:argMeta(0, ":meta"("float"))
	public function set_radius(@:meta("float") radius:Float):Void;

#end
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1740695150)
	@:hash_compatibility(null)
	@:nativeName("get_radius")
	public function get_radius():Float;
#if use_properties
	public extern inline function set_central_horizontal_angle(v: Float): Float {
		set_central_horizontal_angle_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_central_horizontal_angle")
	@:native("set_central_horizontal_angle")
	@:argMeta(0, ":meta"("float"))
	public function set_central_horizontal_angle_impl(@:meta("float") angle:Float):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_central_horizontal_angle")
	@:argMeta(0, ":meta"("float"))
	public function set_central_horizontal_angle(@:meta("float") angle:Float):Void;

#end
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1740695150)
	@:hash_compatibility(null)
	@:nativeName("get_central_horizontal_angle")
	public function get_central_horizontal_angle():Float;
#if use_properties
	public extern inline function set_upper_vertical_angle(v: Float): Float {
		set_upper_vertical_angle_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_upper_vertical_angle")
	@:native("set_upper_vertical_angle")
	@:argMeta(0, ":meta"("float"))
	public function set_upper_vertical_angle_impl(@:meta("float") angle:Float):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_upper_vertical_angle")
	@:argMeta(0, ":meta"("float"))
	public function set_upper_vertical_angle(@:meta("float") angle:Float):Void;

#end
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1740695150)
	@:hash_compatibility(null)
	@:nativeName("get_upper_vertical_angle")
	public function get_upper_vertical_angle():Float;
#if use_properties
	public extern inline function set_lower_vertical_angle(v: Float): Float {
		set_lower_vertical_angle_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_lower_vertical_angle")
	@:native("set_lower_vertical_angle")
	@:argMeta(0, ":meta"("float"))
	public function set_lower_vertical_angle_impl(@:meta("float") angle:Float):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_lower_vertical_angle")
	@:argMeta(0, ":meta"("float"))
	public function set_lower_vertical_angle(@:meta("float") angle:Float):Void;

#end
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1740695150)
	@:hash_compatibility(null)
	@:nativeName("get_lower_vertical_angle")
	public function get_lower_vertical_angle():Float;
#if use_properties
	public extern inline function set_fallback_segments(v: Int): Int {
		set_fallback_segments_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_fallback_segments")
	@:native("set_fallback_segments")
	@:argMeta(0, ":meta"("uint32"))
	public function set_fallback_segments_impl(@:meta("uint32") segments:Int):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_fallback_segments")
	@:argMeta(0, ":meta"("uint32"))
	public function set_fallback_segments(@:meta("uint32") segments:Int):Void;

#end
	@:return_value_meta("uint32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_fallback_segments")
	public function get_fallback_segments():Int;
}