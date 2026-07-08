/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	This class implements the OpenXR Render Model Extension, if enabled it will maintain a list of active render models and provides an interface to the render model data.
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(false) @:is_instantiable(true) @:api_type("core") @:is_resource(false) @:is_node(false) extern class OpenXRRenderModelExtension extends godot.OpenXRExtensionWrapper {
	public function new();
	/**
		Returns [code]true[/code] if OpenXR's render model extension is supported and enabled.
		[b]Note:[/b] This only returns a valid value after OpenXR has been initialized.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_active")
	public function is_active():Bool;
	/**
		Creates a render model object within OpenXR using a render model id.
		[b]Note:[/b] This function is exposed for dependent OpenXR extensions that provide render model ids to be used with the render model extension.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(937000113)
	@:hash_compatibility(null)
	@:nativeName("render_model_create")
	@:argMeta(0, ":meta"("uint64"))
	public function render_model_create(@:meta("uint64") render_model_id:Int):godot.RID;
	/**
		Destroys a render model object within OpenXR that was previously created with [method render_model_create].
		[b]Note:[/b] This function is exposed for dependent OpenXR extensions that provide render model ids to be used with the render model extension.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2722037293.)
	@:hash_compatibility(null)
	@:nativeName("render_model_destroy")
	public function render_model_destroy(render_model:godot.RID):Void;
	/**
		Returns an array of all currently active render models registered with this extension.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2915620761.)
	@:hash_compatibility(null)
	@:nativeName("render_model_get_all")
	public function render_model_get_all():Array<godot.RID>;
	/**
		Returns an instance of a subscene that contains all [MeshInstance3D] nodes that allow you to visualize the render model.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(788010739)
	@:hash_compatibility(null)
	@:nativeName("render_model_new_scene_instance")
	public function render_model_new_scene_instance(render_model:godot.RID):godot.Node3D;
	/**
		Returns a list of active subaction paths for this [param render_model].
		[b]Note:[/b] If different devices are bound to your actions than available in suggested interaction bindings, this information shows paths related to the interaction bindings being mimicked by that device.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2801473409.)
	@:hash_compatibility(null)
	@:nativeName("render_model_get_subaction_paths")
	public function render_model_get_subaction_paths(render_model:godot.RID):godot.PackedStringArray;
	/**
		Returns the top level path associated with this [param render_model]. If provided this identifies whether the render model is associated with the player's hands or other body part.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(642473191)
	@:hash_compatibility(null)
	@:nativeName("render_model_get_top_level_path")
	public function render_model_get_top_level_path(render_model:godot.RID):String;
	/**
		Returns the tracking confidence of the tracking data for the render model.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2350330949.)
	@:hash_compatibility(null)
	@:nativeName("render_model_get_confidence")
	public function render_model_get_confidence(render_model:godot.RID):godot.XRPose_TrackingConfidence;
	/**
		Returns the root transform of a render model. This is the tracked position relative to our [XROrigin3D] node.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1128465797)
	@:hash_compatibility(null)
	@:nativeName("render_model_get_root_transform")
	public function render_model_get_root_transform(render_model:godot.RID):godot.Transform3D;
	/**
		Returns the number of animatable nodes this render model has.
	**/
	@:return_value_meta("uint32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2198884583.)
	@:hash_compatibility(null)
	@:nativeName("render_model_get_animatable_node_count")
	public function render_model_get_animatable_node_count(render_model:godot.RID):Int;
	/**
		Returns the name of the given animatable node.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1464764419)
	@:hash_compatibility(null)
	@:nativeName("render_model_get_animatable_node_name")
	@:argMeta(1, ":meta"("uint32"))
	public function render_model_get_animatable_node_name(render_model:godot.RID, @:meta("uint32") index:Int):String;
	/**
		Returns [code]true[/code] if this animatable node should be visible.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3120086654.)
	@:hash_compatibility(null)
	@:nativeName("render_model_is_animatable_node_visible")
	@:argMeta(1, ":meta"("uint32"))
	public function render_model_is_animatable_node_visible(render_model:godot.RID, @:meta("uint32") index:Int):Bool;
	/**
		Returns the current local transform for an animatable node. This is updated every frame.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1050775521)
	@:hash_compatibility(null)
	@:nativeName("render_model_get_animatable_node_transform")
	@:argMeta(1, ":meta"("uint32"))
	public function render_model_get_animatable_node_transform(render_model:godot.RID, @:meta("uint32") index:Int):godot.Transform3D;
	/**
		Signal arguments: (render_model: RID)
		
		Emitted when a new render model is added.
	**/
	@:signal
	@:nativeName("render_model_added")
	@:signal_arg(0, "render_model", "RID")
	public var render_model_added : godot.Signal;
	/**
		Signal arguments: (render_model: RID)
		
		Emitted when a render model is removed.
	**/
	@:signal
	@:nativeName("render_model_removed")
	@:signal_arg(0, "render_model", "RID")
	public var render_model_removed : godot.Signal;
	/**
		Signal arguments: (render_model: RID)
		
		Emitted when the top level path associated with a render model changed.
	**/
	@:signal
	@:nativeName("render_model_top_level_path_changed")
	@:signal_arg(0, "render_model", "RID")
	public var render_model_top_level_path_changed : godot.Signal;
}