/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	[OpenXRExtensionWrapperExtension] allows clients to implement OpenXR extensions with GDExtension. The extension should be registered with [method register_extension_wrapper].
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(false) @:is_instantiable(true) @:api_type("core") @:is_resource(false) @:is_node(false) extern class OpenXRExtensionWrapperExtension extends godot.Object {
	public function new();
	/**
		Returns a [Dictionary] of OpenXR extensions related to this extension. The [Dictionary] should contain the name of the extension, mapped to a [code]bool *[/code] cast to an integer:
		- If the [code]bool *[/code] is a [code]nullptr[/code] this extension is mandatory.
		- If the [code]bool *[/code] points to a boolean, the boolean will be updated to [code]true[/code] if the extension is enabled.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(2382534195.)
	@:hash_compatibility(null)
	@:nativeName("_get_requested_extensions")
	public function _get_requested_extensions():godot.Dictionary;
	/**
		Returns the number of composition layers this extension wrapper provides via [method _get_composition_layer].
		This will only be called if the extension previously registered itself with [method OpenXRAPIExtension.register_composition_layer_provider].
	**/
	@:return_value_meta("int32")
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(2455072627.)
	@:hash_compatibility(null)
	@:nativeName("_get_composition_layer_count")
	public function _get_composition_layer_count():Int;
	/**
		Returns a pointer to an [code]XrCompositionLayerBaseHeader[/code] struct to provide the given composition layer.
		This will only be called if the extension previously registered itself with [method OpenXRAPIExtension.register_composition_layer_provider].
	**/
	@:return_value_meta("uint64")
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(3744713108.)
	@:hash_compatibility(null)
	@:nativeName("_get_composition_layer")
	@:argMeta(0, ":meta"("int32"))
	public function _get_composition_layer(@:meta("int32") index:Int):Int;
	/**
		Returns an integer that will be used to sort the given composition layer provided via [method _get_composition_layer]. Lower numbers will move the layer to the front of the list, and higher numbers to the end. The default projection layer has an order of [code]0[/code], so layers provided by this method should probably be above or below (but not exactly) [code]0[/code].
		This will only be called if the extension previously registered itself with [method OpenXRAPIExtension.register_composition_layer_provider].
	**/
	@:return_value_meta("int32")
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(3744713108.)
	@:hash_compatibility(null)
	@:nativeName("_get_composition_layer_order")
	@:argMeta(0, ":meta"("int32"))
	public function _get_composition_layer_order(@:meta("int32") index:Int):Int;
	/**
		Returns a [PackedStringArray] of positional tracker names that are used within the extension wrapper.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(2981934095.)
	@:hash_compatibility(null)
	@:nativeName("_get_suggested_tracker_names")
	public function _get_suggested_tracker_names():godot.PackedStringArray;
	/**
		Allows extensions to register additional controller metadata. This function is called even when the OpenXR API is not constructed as the metadata needs to be available to the editor.
		Extensions should also provide metadata regardless of whether they are supported on the host system. The controller data is used to setup action maps for users who may have access to the relevant hardware.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("_on_register_metadata")
	public function _on_register_metadata():Void;
	/**
		Called before the OpenXR instance is created.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("_on_before_instance_created")
	public function _on_before_instance_created():Void;
	/**
		Called right after the OpenXR instance is created.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("_on_instance_created")
	@:argMeta(0, ":meta"("uint64"))
	public function _on_instance_created(@:meta("uint64") instance:Int):Void;
	/**
		Called right before the OpenXR instance is destroyed.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("_on_instance_destroyed")
	public function _on_instance_destroyed():Void;
	/**
		Called right after the OpenXR session is created.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("_on_session_created")
	@:argMeta(0, ":meta"("uint64"))
	public function _on_session_created(@:meta("uint64") session:Int):Void;
	/**
		Called as part of the OpenXR process handling. This happens right before general and physics processing steps of the main loop. During this step controller data is queried and made available to game logic.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("_on_process")
	public function _on_process():Void;
	/**
		Called right before the XR viewports begin their rendering step.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("_on_pre_render")
	public function _on_pre_render():Void;
	/**
		Called right after the main swapchains are (re)created.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("_on_main_swapchains_created")
	public function _on_main_swapchains_created():Void;
	/**
		Called right before the given viewport is rendered.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(2722037293.)
	@:hash_compatibility(null)
	@:nativeName("_on_pre_draw_viewport")
	public function _on_pre_draw_viewport(viewport:godot.RID):Void;
	/**
		Called right after the given viewport is rendered.
		[b]Note:[/b] The draw commands might only be queued at this point, not executed.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(2722037293.)
	@:hash_compatibility(null)
	@:nativeName("_on_post_draw_viewport")
	public function _on_post_draw_viewport(viewport:godot.RID):Void;
	/**
		Called right before the OpenXR session is destroyed.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("_on_session_destroyed")
	public function _on_session_destroyed():Void;
	/**
		Called when the OpenXR session state is changed to idle.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("_on_state_idle")
	public function _on_state_idle():Void;
	/**
		Called when the OpenXR session state is changed to ready. This means OpenXR is ready to set up the session.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("_on_state_ready")
	public function _on_state_ready():Void;
	/**
		Called when the OpenXR session state is changed to synchronized. OpenXR also returns to this state when the application loses focus.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("_on_state_synchronized")
	public function _on_state_synchronized():Void;
	/**
		Called when the OpenXR session state is changed to visible. This means OpenXR is now ready to receive frames.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("_on_state_visible")
	public function _on_state_visible():Void;
	/**
		Called when the OpenXR session state is changed to focused. This state is the active state when the game runs.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("_on_state_focused")
	public function _on_state_focused():Void;
	/**
		Called when the OpenXR session state is changed to stopping.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("_on_state_stopping")
	public function _on_state_stopping():Void;
	/**
		Called when the OpenXR session state is changed to loss pending.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("_on_state_loss_pending")
	public function _on_state_loss_pending():Void;
	/**
		Called when the OpenXR session state is changed to exiting.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("_on_state_exiting")
	public function _on_state_exiting():Void;
	/**
		Gets an array of [Dictionary]s that represent properties, just like [method Object._get_property_list], that will be added to [OpenXRCompositionLayer] nodes.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(2915620761.)
	@:hash_compatibility(null)
	@:nativeName("_get_viewport_composition_layer_extension_properties")
	public function _get_viewport_composition_layer_extension_properties():Array<godot.Dictionary>;
	/**
		Gets a [Dictionary] containing the default values for the properties returned by [method _get_viewport_composition_layer_extension_properties].
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(2382534195.)
	@:hash_compatibility(null)
	@:nativeName("_get_viewport_composition_layer_extension_property_defaults")
	public function _get_viewport_composition_layer_extension_property_defaults():godot.Dictionary;
	/**
		Returns the created [OpenXRAPIExtension], which can be used to access the OpenXR API.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1637791613)
	@:hash_compatibility(null)
	@:nativeName("get_openxr_api")
	public function get_openxr_api():godot.OpenXRAPIExtension;
	/**
		Registers the extension. This should happen at core module initialization level.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("register_extension_wrapper")
	public function register_extension_wrapper():Void;
}