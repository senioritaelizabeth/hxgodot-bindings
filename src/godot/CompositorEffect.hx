/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	This resource defines a custom rendering effect that can be applied to [Viewport]s through the viewports' [Environment]. You can implement a callback that is called during rendering at a given stage of the rendering pipeline and allows you to insert additional passes. Note that this callback happens on the rendering thread. CompositorEffect is an abstract base class and must be extended to implement specific rendering logic.
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(true) @:is_instantiable(true) @:api_type("core") @:is_resource(true) @:is_node(false) extern class CompositorEffect extends godot.Resource {
	public function new();
#if use_properties
	/**
		If [code]true[/code] this rendering effect is applied to any viewport it is added to.
	**/
	@:index(null)
	@:getter("get_enabled")
	@:setter("set_enabled")
	public var enabled(get, set) : Bool;
#else

	/**
		If [code]true[/code] this rendering effect is applied to any viewport it is added to.
	**/
	@:index(null)
	@:getter("get_enabled")
	@:setter("set_enabled")
	public var enabled : Bool;
#end
#if !use_properties
	/**
		The type of effect that is implemented, determines at what stage of rendering the callback is called.
	**/
	@:index(null)
	@:getter("get_effect_callback_type")
	@:setter("set_effect_callback_type")
	public var effect_callback_type : Int;
#end
#if use_properties
	/**
		If [code]true[/code] and MSAA is enabled, this will trigger a color buffer resolve before the effect is run.
		[b]Note:[/b] In [method _render_callback], to access the resolved buffer use:
		[codeblock]
		var render_scene_buffers = render_data.get_render_scene_buffers()
		var color_buffer = render_scene_buffers.get_texture("render_buffers", "color")
		[/codeblock]
	**/
	@:index(null)
	@:getter("get_access_resolved_color")
	@:setter("set_access_resolved_color")
	public var access_resolved_color(get, set) : Bool;
#else

	/**
		If [code]true[/code] and MSAA is enabled, this will trigger a color buffer resolve before the effect is run.
		[b]Note:[/b] In [method _render_callback], to access the resolved buffer use:
		[codeblock]
		var render_scene_buffers = render_data.get_render_scene_buffers()
		var color_buffer = render_scene_buffers.get_texture("render_buffers", "color")
		[/codeblock]
	**/
	@:index(null)
	@:getter("get_access_resolved_color")
	@:setter("set_access_resolved_color")
	public var access_resolved_color : Bool;
#end
#if use_properties
	/**
		If [code]true[/code] and MSAA is enabled, this will trigger a depth buffer resolve before the effect is run.
		[b]Note:[/b] In [method _render_callback], to access the resolved buffer use:
		[codeblock]
		var render_scene_buffers = render_data.get_render_scene_buffers()
		var depth_buffer = render_scene_buffers.get_texture("render_buffers", "depth")
		[/codeblock]
	**/
	@:index(null)
	@:getter("get_access_resolved_depth")
	@:setter("set_access_resolved_depth")
	public var access_resolved_depth(get, set) : Bool;
#else

	/**
		If [code]true[/code] and MSAA is enabled, this will trigger a depth buffer resolve before the effect is run.
		[b]Note:[/b] In [method _render_callback], to access the resolved buffer use:
		[codeblock]
		var render_scene_buffers = render_data.get_render_scene_buffers()
		var depth_buffer = render_scene_buffers.get_texture("render_buffers", "depth")
		[/codeblock]
	**/
	@:index(null)
	@:getter("get_access_resolved_depth")
	@:setter("set_access_resolved_depth")
	public var access_resolved_depth : Bool;
#end
#if use_properties
	/**
		If [code]true[/code] this triggers motion vectors being calculated during the opaque render state.
		[b]Note:[/b] In [method _render_callback], to access the motion vector buffer use:
		[codeblock]
		var render_scene_buffers = render_data.get_render_scene_buffers()
		var motion_buffer = render_scene_buffers.get_velocity_texture()
		[/codeblock]
	**/
	@:index(null)
	@:getter("get_needs_motion_vectors")
	@:setter("set_needs_motion_vectors")
	public var needs_motion_vectors(get, set) : Bool;
#else

	/**
		If [code]true[/code] this triggers motion vectors being calculated during the opaque render state.
		[b]Note:[/b] In [method _render_callback], to access the motion vector buffer use:
		[codeblock]
		var render_scene_buffers = render_data.get_render_scene_buffers()
		var motion_buffer = render_scene_buffers.get_velocity_texture()
		[/codeblock]
	**/
	@:index(null)
	@:getter("get_needs_motion_vectors")
	@:setter("set_needs_motion_vectors")
	public var needs_motion_vectors : Bool;
#end
#if use_properties
	/**
		If [code]true[/code] this triggers normal and roughness data to be output during our depth pre-pass, only applicable for the Forward+ renderer.
		[b]Note:[/b] In [method _render_callback], to access the roughness buffer use:
		[codeblock]
		var render_scene_buffers = render_data.get_render_scene_buffers()
		var roughness_buffer = render_scene_buffers.get_texture("forward_clustered", "normal_roughness")
		[/codeblock]
		The raw normal and roughness buffer is stored in an optimized format, different than the one available in Spatial shaders. When sampling the buffer, a conversion function must be applied. Use this function, copied from [url=https://github.com/godotengine/godot/blob/da5f39889f155658cef7f7ec3cc1abb94e17d815/servers/rendering/renderer_rd/shaders/forward_clustered/scene_forward_clustered_inc.glsl#L334-L341]here[/url]:
		[codeblock]
		vec4 normal_roughness_compatibility(vec4 p_normal_roughness) {
		    float roughness = p_normal_roughness.w;
		    if (roughness > 0.5) {
		        roughness = 1.0 - roughness;
		    }
		    roughness /= (127.0 / 255.0);
		    return vec4(normalize(p_normal_roughness.xyz * 2.0 - 1.0) * 0.5 + 0.5, roughness);
		}
		[/codeblock]
	**/
	@:index(null)
	@:getter("get_needs_normal_roughness")
	@:setter("set_needs_normal_roughness")
	public var needs_normal_roughness(get, set) : Bool;
#else

	/**
		If [code]true[/code] this triggers normal and roughness data to be output during our depth pre-pass, only applicable for the Forward+ renderer.
		[b]Note:[/b] In [method _render_callback], to access the roughness buffer use:
		[codeblock]
		var render_scene_buffers = render_data.get_render_scene_buffers()
		var roughness_buffer = render_scene_buffers.get_texture("forward_clustered", "normal_roughness")
		[/codeblock]
		The raw normal and roughness buffer is stored in an optimized format, different than the one available in Spatial shaders. When sampling the buffer, a conversion function must be applied. Use this function, copied from [url=https://github.com/godotengine/godot/blob/da5f39889f155658cef7f7ec3cc1abb94e17d815/servers/rendering/renderer_rd/shaders/forward_clustered/scene_forward_clustered_inc.glsl#L334-L341]here[/url]:
		[codeblock]
		vec4 normal_roughness_compatibility(vec4 p_normal_roughness) {
		    float roughness = p_normal_roughness.w;
		    if (roughness > 0.5) {
		        roughness = 1.0 - roughness;
		    }
		    roughness /= (127.0 / 255.0);
		    return vec4(normalize(p_normal_roughness.xyz * 2.0 - 1.0) * 0.5 + 0.5, roughness);
		}
		[/codeblock]
	**/
	@:index(null)
	@:getter("get_needs_normal_roughness")
	@:setter("set_needs_normal_roughness")
	public var needs_normal_roughness : Bool;
#end
#if use_properties
	/**
		If [code]true[/code] this triggers specular data being rendered to a separate buffer and combined after effects have been applied, only applicable for the Forward+ renderer.
	**/
	@:index(null)
	@:getter("get_needs_separate_specular")
	@:setter("set_needs_separate_specular")
	public var needs_separate_specular(get, set) : Bool;
#else

	/**
		If [code]true[/code] this triggers specular data being rendered to a separate buffer and combined after effects have been applied, only applicable for the Forward+ renderer.
	**/
	@:index(null)
	@:getter("get_needs_separate_specular")
	@:setter("set_needs_separate_specular")
	public var needs_separate_specular : Bool;
#end
	/**
		Implement this function with your custom rendering code. [param effect_callback_type] should always match the effect callback type you've specified in [member effect_callback_type]. [param render_data] provides access to the rendering state, it is only valid during rendering and should not be stored.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(2153422729.)
	@:hash_compatibility(null)
	@:nativeName("_render_callback")
	@:argMeta(0, ":meta"("int32"))
	public function _render_callback(@:meta("int32") effect_callback_type:Int, render_data:godot.RenderData):Void;
#if use_properties
	public extern inline function set_enabled(v: Bool): Bool {
		set_enabled_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_enabled")
	@:native("set_enabled")
	public function set_enabled_impl(enabled:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_enabled")
	public function set_enabled(enabled:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("get_enabled")
	public function get_enabled():Bool;
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1390728419)
	@:hash_compatibility(null)
	@:nativeName("set_effect_callback_type")
	public function set_effect_callback_type(effect_callback_type:godot.CompositorEffect_EffectCallbackType):Void;
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1221912590)
	@:hash_compatibility(null)
	@:nativeName("get_effect_callback_type")
	public function get_effect_callback_type():godot.CompositorEffect_EffectCallbackType;
#if use_properties
	public extern inline function set_access_resolved_color(v: Bool): Bool {
		set_access_resolved_color_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_access_resolved_color")
	@:native("set_access_resolved_color")
	public function set_access_resolved_color_impl(enable:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_access_resolved_color")
	public function set_access_resolved_color(enable:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("get_access_resolved_color")
	public function get_access_resolved_color():Bool;
#if use_properties
	public extern inline function set_access_resolved_depth(v: Bool): Bool {
		set_access_resolved_depth_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_access_resolved_depth")
	@:native("set_access_resolved_depth")
	public function set_access_resolved_depth_impl(enable:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_access_resolved_depth")
	public function set_access_resolved_depth(enable:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("get_access_resolved_depth")
	public function get_access_resolved_depth():Bool;
#if use_properties
	public extern inline function set_needs_motion_vectors(v: Bool): Bool {
		set_needs_motion_vectors_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_needs_motion_vectors")
	@:native("set_needs_motion_vectors")
	public function set_needs_motion_vectors_impl(enable:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_needs_motion_vectors")
	public function set_needs_motion_vectors(enable:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("get_needs_motion_vectors")
	public function get_needs_motion_vectors():Bool;
#if use_properties
	public extern inline function set_needs_normal_roughness(v: Bool): Bool {
		set_needs_normal_roughness_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_needs_normal_roughness")
	@:native("set_needs_normal_roughness")
	public function set_needs_normal_roughness_impl(enable:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_needs_normal_roughness")
	public function set_needs_normal_roughness(enable:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("get_needs_normal_roughness")
	public function get_needs_normal_roughness():Bool;
#if use_properties
	public extern inline function set_needs_separate_specular(v: Bool): Bool {
		set_needs_separate_specular_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_needs_separate_specular")
	@:native("set_needs_separate_specular")
	public function set_needs_separate_specular_impl(enable:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_needs_separate_specular")
	public function set_needs_separate_specular(enable:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("get_needs_separate_specular")
	public function get_needs_separate_specular():Bool;
}