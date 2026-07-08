/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	Abstract scene data object, exists for the duration of rendering a single viewport. See also [RenderSceneDataRD], [RenderData], and [RenderDataRD].
	[b]Note:[/b] This is an internal rendering server object. Do not instantiate this class from a script.
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(false) @:is_instantiable(false) @:api_type("core") @:is_resource(false) @:is_node(false) extern class RenderSceneData extends godot.Object {
	public function new();
	/**
		Returns the camera transform used to render this frame.
		[b]Note:[/b] If more than one view is rendered, this will return a centered transform.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3229777777.)
	@:hash_compatibility(null)
	@:nativeName("get_cam_transform")
	public function get_cam_transform():godot.Transform3D;
	/**
		Returns the camera projection used to render this frame.
		[b]Note:[/b] If more than one view is rendered, this will return a combined projection.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2910717950.)
	@:hash_compatibility(null)
	@:nativeName("get_cam_projection")
	public function get_cam_projection():godot.Projection;
	/**
		Returns the number of views being rendered.
	**/
	@:return_value_meta("uint32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_view_count")
	public function get_view_count():Int;
	/**
		Returns the eye offset per view used to render this frame. This is the offset between our camera transform and the eye transform.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(711720468)
	@:hash_compatibility(null)
	@:nativeName("get_view_eye_offset")
	@:argMeta(0, ":meta"("uint32"))
	public function get_view_eye_offset(@:meta("uint32") view:Int):godot.Vector3;
	/**
		Returns the view projection per view used to render this frame.
		[b]Note:[/b] If a single view is rendered, this returns the camera projection. If more than one view is rendered, this will return a projection for the given view including the eye offset.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3179846605.)
	@:hash_compatibility(null)
	@:nativeName("get_view_projection")
	@:argMeta(0, ":meta"("uint32"))
	public function get_view_projection(@:meta("uint32") view:Int):godot.Projection;
	/**
		Return the [RID] of the uniform buffer containing the scene data as a UBO.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2944877500.)
	@:hash_compatibility(null)
	@:nativeName("get_uniform_buffer")
	public function get_uniform_buffer():godot.RID;
}