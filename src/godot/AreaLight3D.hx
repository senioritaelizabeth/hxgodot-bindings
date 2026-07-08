/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	An area light is a type of [Light3D] node that emits light over a two-dimensional area, in the shape of a rectangle. The light is attenuated throughout the distance. This attenuation can be configured by changing the energy, [member area_attenuation], and [member area_range].
	Light is emitted in the -Z direction of the node's global basis. For an unrotated light, this means that the light is emitted forwards, illuminating the front side of a 3D model (see [constant Vector3.FORWARD] and [constant Vector3.MODEL_FRONT]).
	Area lights can cast soft shadows using PCSS, which you can control by tweaking the size parameter. The shadow map is drawn from the center of the light.
	[b]Note:[/b] Area lights have limited support in the Mobile and Compatibility renderers. In the Mobile renderer, the size of the penumbra doesn't vary as it should with PCSS. In Compatibility, area lights cannot cast shadows.
	[b]Warning:[/b] Shadows cast by an area light may look incorrect if the object casting shadows doesn't have enough subdivisions and it's very close to the area light. This is the same limitation as the Dual Paraboloid shadow mode on an [OmniLight3D].
	[b]Performance:[/b] Area lights are more demanding on the GPU compared to omni and spot lights. In Forward+, there is an additional GPU cost on [i]all[/i] rendered objects as soon as one area light is present in the view frustum (due to the nature of clustered lighting). Consider using them only for cinematics or when targeting high-end devices.
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(false) @:is_instantiable(true) @:api_type("core") @:is_resource(false) @:is_node(true) extern class AreaLight3D extends godot.Light3D {
	public function new();
#if use_properties
	public extern inline function get_area_range(): Float {
		return cast get_param(4);
	}
	public extern inline function set_area_range(v: Float): Float {
		set_param(4, cast v);
		return v;
	}

	/**
		The range of the area in meters. This determines the maximum distance from any point on the area at which the area can still emit light.
	**/
	@:index(4)
	@:getter("get_param")
	@:setter("set_param")
	public var area_range(get, set) : Float;
#else

	/**
		The range of the area in meters. This determines the maximum distance from any point on the area at which the area can still emit light.
	**/
	@:index(4)
	@:getter("get_param")
	@:setter("set_param")
	public var area_range : Float;
#end
#if use_properties
	public extern inline function get_area_attenuation() { return get_param(); }
	public extern inline function get_area_attenuation(): Float {
		return cast get_param(6);
	}
	public extern inline function set_area_attenuation(v: Float): Float {
		set_param(6, cast v);
		return v;
	}

	/**
		Controls the distance attenuation function for this area light.
		A value of [code]0.0[/code] will maintain a constant brightness through most of the range, but will smoothly attenuate the light at the edge of the range. Use a value of [code]2.0[/code] for physically accurate lights as it results in the proper inverse square attenuation.
		[b]Note:[/b] Setting attenuation to [code]2.0[/code] or higher may result in distant objects receiving minimal light, even when within range. For example, with a range of [code]4096[/code], an object at [code]100[/code] units is attenuated by a factor of [code]0.0001[/code]. With a default brightness of [code]1[/code], the light would not be visible at that distance.
		[b]Note:[/b] Using negative values or values higher than [code]10.0[/code] may lead to unexpected results.
	**/
	@:index(6)
	@:getter("get_param")
	@:setter("set_param")
	public var area_attenuation(get, set) : Float;
#else

	/**
		Controls the distance attenuation function for this area light.
		A value of [code]0.0[/code] will maintain a constant brightness through most of the range, but will smoothly attenuate the light at the edge of the range. Use a value of [code]2.0[/code] for physically accurate lights as it results in the proper inverse square attenuation.
		[b]Note:[/b] Setting attenuation to [code]2.0[/code] or higher may result in distant objects receiving minimal light, even when within range. For example, with a range of [code]4096[/code], an object at [code]100[/code] units is attenuated by a factor of [code]0.0001[/code]. With a default brightness of [code]1[/code], the light would not be visible at that distance.
		[b]Note:[/b] Using negative values or values higher than [code]10.0[/code] may lead to unexpected results.
	**/
	@:index(6)
	@:getter("get_param")
	@:setter("set_param")
	public var area_attenuation : Float;
#end
#if use_properties
	/**
		Defines whether the energy is normalized (divided) by the surface area of the light. If set to [code]true[/code], changing the size does not affect the total energy output, and does not dramatically alter the brightness of the scene.
	**/
	@:index(null)
	@:getter("is_area_normalizing_energy")
	@:setter("set_area_normalize_energy")
	public var area_normalize_energy(get, set) : Bool;
#else

	/**
		Defines whether the energy is normalized (divided) by the surface area of the light. If set to [code]true[/code], changing the size does not affect the total energy output, and does not dramatically alter the brightness of the scene.
	**/
	@:index(null)
	@:getter("is_area_normalizing_energy")
	@:setter("set_area_normalize_energy")
	public var area_normalize_energy : Bool;
#end
#if use_properties
	/**
		The extents (width and height) of the area in meters.
	**/
	@:index(null)
	@:getter("get_area_size")
	@:setter("set_area_size")
	@:reassignOnSubfieldEdit(set_area_size_impl, x, y)
	public var area_size(get, set) : godot.Vector2;
#else

	/**
		The extents (width and height) of the area in meters.
	**/
	@:index(null)
	@:getter("get_area_size")
	@:setter("set_area_size")
	public var area_size : godot.Vector2;
#end
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4051416890.)
	@:hash_compatibility(null)
	@:nativeName("set_area_texture")
	public function set_area_texture(texture:godot.Texture2D):Void;
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3635182373.)
	@:hash_compatibility(null)
	@:nativeName("get_area_texture")
	public function get_area_texture():godot.Texture2D;
#if use_properties
	public extern inline function set_area_size(v: godot.Vector2): godot.Vector2 {
		set_area_size_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(743155724)
	@:hash_compatibility(null)
	@:nativeName("set_area_size")
	@:native("set_area_size")
	public function set_area_size_impl(area_size:godot.Vector2):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(743155724)
	@:hash_compatibility(null)
	@:nativeName("set_area_size")
	public function set_area_size(area_size:godot.Vector2):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3341600327.)
	@:hash_compatibility(null)
	@:nativeName("get_area_size")
	public function get_area_size():godot.Vector2;
#if use_properties
	public extern inline function set_area_normalize_energy(v: Bool): Bool {
		set_area_normalize_energy_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_area_normalize_energy")
	@:native("set_area_normalize_energy")
	public function set_area_normalize_energy_impl(enable:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_area_normalize_energy")
	public function set_area_normalize_energy(enable:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_area_normalizing_energy")
	@:native("is_area_normalizing_energy")
	public function get_area_normalize_energy():Bool;
}