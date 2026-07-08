/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	This class allows for a RenderData implementation to be made in GDExtension.
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(false) @:is_instantiable(true) @:api_type("core") @:is_resource(false) @:is_node(false) extern class RenderDataExtension extends godot.RenderData {
	public function new();
	/**
		Implement this in GDExtension to return the implementation's [RenderSceneBuffers] object.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(2793216201.)
	@:hash_compatibility(null)
	@:nativeName("_get_render_scene_buffers")
	public function _get_render_scene_buffers():godot.RenderSceneBuffers;
	/**
		Implement this in GDExtension to return the implementation's [RenderSceneDataExtension] object.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(1288715698)
	@:hash_compatibility(null)
	@:nativeName("_get_render_scene_data")
	public function _get_render_scene_data():godot.RenderSceneData;
	/**
		Implement this in GDExtension to return the [RID] of the implementation's environment object.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(2944877500.)
	@:hash_compatibility(null)
	@:nativeName("_get_environment")
	public function _get_environment():godot.RID;
	/**
		Implement this in GDExtension to return the [RID] for the implementation's camera attributes object.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(2944877500.)
	@:hash_compatibility(null)
	@:nativeName("_get_camera_attributes")
	public function _get_camera_attributes():godot.RID;
}