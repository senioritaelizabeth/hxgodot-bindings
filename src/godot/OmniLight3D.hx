/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	An Omnidirectional light is a type of [Light3D] that emits light in all directions. The light is attenuated by distance and this attenuation can be configured by changing its energy, radius, and attenuation parameters.
	[b]Note:[/b] When using the Mobile rendering method, only 8 omni lights can be displayed on each mesh resource. Attempting to display more than 8 omni lights on a single mesh resource will result in omni lights flickering in and out as the camera moves. When using the Compatibility rendering method, only 8 omni lights can be displayed on each mesh resource by default, but this can be increased by adjusting [member ProjectSettings.rendering/limits/opengl/max_lights_per_object].
	[b]Note:[/b] When using the Mobile or Compatibility rendering methods, omni lights will only correctly affect meshes whose visibility AABB intersects with the light's AABB. If using a shader to deform the mesh in a way that makes it go outside its AABB, [member GeometryInstance3D.extra_cull_margin] must be increased on the mesh. Otherwise, the light may not be visible on the mesh.
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(false) @:is_instantiable(true) @:api_type("core") @:is_resource(false) @:is_node(true) extern class OmniLight3D extends godot.Light3D {
	public function new();
#if use_properties
	public extern inline function get_omni_range(): Float {
		return cast get_param(4);
	}
	public extern inline function set_omni_range(v: Float): Float {
		set_param(4, cast v);
		return v;
	}

	/**
		The light's radius. Note that the effectively lit area may appear to be smaller depending on the [member omni_attenuation] in use. No matter the [member omni_attenuation] in use, the light will never reach anything outside this radius.
		[b]Note:[/b] [member omni_range] is not affected by [member Node3D.scale] (the light's scale or its parent's scale).
	**/
	@:index(4)
	@:getter("get_param")
	@:setter("set_param")
	public var omni_range(get, set) : Float;
#else

	/**
		The light's radius. Note that the effectively lit area may appear to be smaller depending on the [member omni_attenuation] in use. No matter the [member omni_attenuation] in use, the light will never reach anything outside this radius.
		[b]Note:[/b] [member omni_range] is not affected by [member Node3D.scale] (the light's scale or its parent's scale).
	**/
	@:index(4)
	@:getter("get_param")
	@:setter("set_param")
	public var omni_range : Float;
#end
#if use_properties
	public extern inline function get_omni_attenuation() { return get_param(); }
	public extern inline function get_omni_attenuation(): Float {
		return cast get_param(6);
	}
	public extern inline function set_omni_attenuation(v: Float): Float {
		set_param(6, cast v);
		return v;
	}

	/**
		Controls the distance attenuation function for omnilights.
		A value of [code]0.0[/code] will maintain a constant brightness through most of the range, but smoothly attenuate the light at the edge of the range. Use a value of [code]2.0[/code] for physically accurate lights as it results in the proper inverse square attenutation.
		[b]Note:[/b] Setting attenuation to [code]2.0[/code] or higher may result in distant objects receiving minimal light, even within range. For example, with a range of [code]4096[/code], an object at [code]100[/code] units is attenuated by a factor of [code]0.0001[/code]. With a default brightness of [code]1[/code], the light would not be visible at that distance.
		[b]Note:[/b] Using negative or values higher than [code]10.0[/code] may lead to unexpected results.
	**/
	@:index(6)
	@:getter("get_param")
	@:setter("set_param")
	public var omni_attenuation(get, set) : Float;
#else

	/**
		Controls the distance attenuation function for omnilights.
		A value of [code]0.0[/code] will maintain a constant brightness through most of the range, but smoothly attenuate the light at the edge of the range. Use a value of [code]2.0[/code] for physically accurate lights as it results in the proper inverse square attenutation.
		[b]Note:[/b] Setting attenuation to [code]2.0[/code] or higher may result in distant objects receiving minimal light, even within range. For example, with a range of [code]4096[/code], an object at [code]100[/code] units is attenuated by a factor of [code]0.0001[/code]. With a default brightness of [code]1[/code], the light would not be visible at that distance.
		[b]Note:[/b] Using negative or values higher than [code]10.0[/code] may lead to unexpected results.
	**/
	@:index(6)
	@:getter("get_param")
	@:setter("set_param")
	public var omni_attenuation : Float;
#end
#if !use_properties
	/**
		See [enum ShadowMode].
	**/
	@:index(null)
	@:getter("get_shadow_mode")
	@:setter("set_shadow_mode")
	public var omni_shadow_mode : Int;
#end
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(121862228)
	@:hash_compatibility(null)
	@:nativeName("set_shadow_mode")
	public function set_shadow_mode(mode:godot.OmniLight3D_ShadowMode):Void;
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4181586331.)
	@:hash_compatibility(null)
	@:nativeName("get_shadow_mode")
	public function get_shadow_mode():godot.OmniLight3D_ShadowMode;
}