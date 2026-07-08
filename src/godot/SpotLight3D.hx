/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	A Spotlight is a type of [Light3D] node that emits lights in a specific direction, in the shape of a cone. The light is attenuated through the distance. This attenuation can be configured by changing the energy, radius and attenuation parameters of [Light3D].
	Light is emitted in the -Z direction of the node's global basis. For an unrotated light, this means that the light is emitted forwards, illuminating the front side of a 3D model (see [constant Vector3.FORWARD] and [constant Vector3.MODEL_FRONT]).
	[b]Note:[/b] When using the Mobile rendering method, only 8 spot lights can be displayed on each mesh resource. Attempting to display more than 8 spot lights on a single mesh resource will result in spot lights flickering in and out as the camera moves. When using the Compatibility rendering method, only 8 spot lights can be displayed on each mesh resource by default, but this can be increased by adjusting [member ProjectSettings.rendering/limits/opengl/max_lights_per_object].
	[b]Note:[/b] When using the Mobile or Compatibility rendering methods, spot lights will only correctly affect meshes whose visibility AABB intersects with the light's AABB. If using a shader to deform the mesh in a way that makes it go outside its AABB, [member GeometryInstance3D.extra_cull_margin] must be increased on the mesh. Otherwise, the light may not be visible on the mesh.
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(false) @:is_instantiable(true) @:api_type("core") @:is_resource(false) @:is_node(true) extern class SpotLight3D extends godot.Light3D {
	public function new();
#if use_properties
	public extern inline function get_spot_range(): Float {
		return cast get_param(4);
	}
	public extern inline function set_spot_range(v: Float): Float {
		set_param(4, cast v);
		return v;
	}

	/**
		The maximal range that can be reached by the spotlight. Note that the effectively lit area may appear to be smaller depending on the [member spot_attenuation] in use. No matter the [member spot_attenuation] in use, the light will never reach anything outside this range.
		[b]Note:[/b] [member spot_range] is not affected by [member Node3D.scale] (the light's scale or its parent's scale).
	**/
	@:index(4)
	@:getter("get_param")
	@:setter("set_param")
	public var spot_range(get, set) : Float;
#else

	/**
		The maximal range that can be reached by the spotlight. Note that the effectively lit area may appear to be smaller depending on the [member spot_attenuation] in use. No matter the [member spot_attenuation] in use, the light will never reach anything outside this range.
		[b]Note:[/b] [member spot_range] is not affected by [member Node3D.scale] (the light's scale or its parent's scale).
	**/
	@:index(4)
	@:getter("get_param")
	@:setter("set_param")
	public var spot_range : Float;
#end
#if use_properties
	public extern inline function get_spot_attenuation(): Float {
		return cast get_param(6);
	}
	public extern inline function set_spot_attenuation(v: Float): Float {
		set_param(6, cast v);
		return v;
	}

	/**
		Controls the distance attenuation function for spotlights.
		A value of [code]0.0[/code] will maintain a constant brightness through most of the range, but smoothly attenuate the light at the edge of the range. Use a value of [code]2.0[/code] for physically accurate lights as it results in the proper inverse square attenutation.
		[b]Note:[/b] Setting attenuation to [code]2.0[/code] or higher may result in distant objects receiving minimal light, even within range. For example, with a range of [code]4096[/code], an object at [code]100[/code] units is attenuated by a factor of [code]0.0001[/code]. With a default brightness of [code]1[/code], the light would not be visible at that distance.
		[b]Note:[/b] Using negative or values higher than [code]10.0[/code] may lead to unexpected results.
	**/
	@:index(6)
	@:getter("get_param")
	@:setter("set_param")
	public var spot_attenuation(get, set) : Float;
#else

	/**
		Controls the distance attenuation function for spotlights.
		A value of [code]0.0[/code] will maintain a constant brightness through most of the range, but smoothly attenuate the light at the edge of the range. Use a value of [code]2.0[/code] for physically accurate lights as it results in the proper inverse square attenutation.
		[b]Note:[/b] Setting attenuation to [code]2.0[/code] or higher may result in distant objects receiving minimal light, even within range. For example, with a range of [code]4096[/code], an object at [code]100[/code] units is attenuated by a factor of [code]0.0001[/code]. With a default brightness of [code]1[/code], the light would not be visible at that distance.
		[b]Note:[/b] Using negative or values higher than [code]10.0[/code] may lead to unexpected results.
	**/
	@:index(6)
	@:getter("get_param")
	@:setter("set_param")
	public var spot_attenuation : Float;
#end
#if use_properties
	public extern inline function get_spot_angle(): Float {
		return cast get_param(7);
	}
	public extern inline function set_spot_angle(v: Float): Float {
		set_param(7, cast v);
		return v;
	}

	/**
		The spotlight's angle in degrees. This is the angular radius, meaning the angle from the -Z axis, the cone's center, to the edge of the cone. The default angular radius of 45 degrees corresponds to a cone with an angular diameter of 90 degrees.
		[b]Note:[/b] [member spot_angle] is not affected by [member Node3D.scale] (the light's scale or its parent's scale).
	**/
	@:index(7)
	@:getter("get_param")
	@:setter("set_param")
	public var spot_angle(get, set) : Float;
#else

	/**
		The spotlight's angle in degrees. This is the angular radius, meaning the angle from the -Z axis, the cone's center, to the edge of the cone. The default angular radius of 45 degrees corresponds to a cone with an angular diameter of 90 degrees.
		[b]Note:[/b] [member spot_angle] is not affected by [member Node3D.scale] (the light's scale or its parent's scale).
	**/
	@:index(7)
	@:getter("get_param")
	@:setter("set_param")
	public var spot_angle : Float;
#end
#if use_properties
	public extern inline function get_spot_angle_attenuation() { return get_param(); }
	public extern inline function get_spot_angle_attenuation(): Float {
		return cast get_param(8);
	}
	public extern inline function set_spot_angle_attenuation(v: Float): Float {
		set_param(8, cast v);
		return v;
	}

	/**
		The spotlight's [i]angular[/i] attenuation curve. See also [member spot_attenuation].
	**/
	@:index(8)
	@:getter("get_param")
	@:setter("set_param")
	public var spot_angle_attenuation(get, set) : Float;
#else

	/**
		The spotlight's [i]angular[/i] attenuation curve. See also [member spot_attenuation].
	**/
	@:index(8)
	@:getter("get_param")
	@:setter("set_param")
	public var spot_angle_attenuation : Float;
#end
}