/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	Abstract render data object, exists for the duration of rendering a single viewport. See also [RenderDataRD], [RenderSceneData], and [RenderSceneDataRD].
	[b]Note:[/b] This is an internal rendering server object. Do not instantiate this class from a script.
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(false) @:is_instantiable(false) @:api_type("core") @:is_resource(false) @:is_node(false) extern class RenderData extends godot.Object {
	public function new();
	/**
		Returns the [RenderSceneBuffers] object managing the scene buffers for rendering this viewport.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2793216201.)
	@:hash_compatibility(null)
	@:nativeName("get_render_scene_buffers")
	public function get_render_scene_buffers():godot.RenderSceneBuffers;
	/**
		Returns the [RenderSceneData] object managing this frames scene data.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1288715698)
	@:hash_compatibility(null)
	@:nativeName("get_render_scene_data")
	public function get_render_scene_data():godot.RenderSceneData;
	/**
		Returns the [RID] of the environment object in the [RenderingServer] being used to render this viewport.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2944877500.)
	@:hash_compatibility(null)
	@:nativeName("get_environment")
	public function get_environment():godot.RID;
	/**
		Returns the [RID] of the camera attributes object in the [RenderingServer] being used to render this viewport.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2944877500.)
	@:hash_compatibility(null)
	@:nativeName("get_camera_attributes")
	public function get_camera_attributes():godot.RID;
}