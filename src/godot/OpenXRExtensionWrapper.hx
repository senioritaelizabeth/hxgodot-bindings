/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	[OpenXRExtensionWrapper] allows implementing OpenXR extensions with GDExtension. The extension should be registered with [method register_extension_wrapper].
	When [OpenXRInterface] is initialized as the primary interface and any [Viewport] has [member Viewport.use_xr] set to [code]true[/code], OpenXR will become involved in Godot's rendering process. If [member ProjectSettings.rendering/driver/threads/thread_model] is set to "Separate", Godot's renderer will run on its own thread, and special care must be taken in all [OpenXRExtensionWrapper]s in order to prevent crashes or unexpected behavior. Some virtual methods will be called on the render thread, and any data they access should not be directly written to on the main thread. This is to prevent two potential issues:
	1. Changes intended for the next frame, taking effect on the current frame. When using the "Separate" thread model, the main thread will immediately start working on the next frame while the render thread may still be rendering the current frame. If the main thread changes anything used by the render thread directly, the change could end up being used one frame earlier than intended.
	2. Reading and writing to the same data at the same time from different threads can lead to the render thread using data in an invalid state.
	In most cases, the solution is to use [method RenderingServer.call_on_render_thread] to schedule [Callable]s to write to any data used on the render thread. When using the "Separate" thread model, these [Callable]s will run after the renderer finishes the current frame and before it starts rendering the next frame. When not using this mode, they'll run immediately, so it's recommended to always use [method RenderingServer.call_on_render_thread] in these cases, which will allow your code to do the right thing regardless of the thread model.
	Any virtual methods that run on the render thread will be noted below.
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(false) @:is_instantiable(true) @:api_type("core") @:is_resource(false) @:is_node(false) extern class OpenXRExtensionWrapper extends godot.Object {
	public function new();
	/**
		Returns a [Dictionary] of OpenXR extensions related to this extension. [param xr_version] specifies the OpenXR version we're instantiating. This will be zero if the editor requests this list to flag supported features. The [Dictionary] should contain the name of the extension, mapped to a [code]bool *[/code] cast to an integer:
		- If the [code]bool *[/code] is a [code]nullptr[/code] this extension is mandatory.
		- If the [code]bool *[/code] points to a boolean, the boolean will be updated to [code]true[/code] if the extension is enabled.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(3554694381.)
	@:hash_compatibility([2382534195.])
	@:nativeName("_get_requested_extensions")
	@:argMeta(0, ":meta"("uint64"))
	public function _get_requested_extensions(@:meta("uint64") xr_version:Int):godot.Dictionary;
	/**
		Called before [method _set_view_configuration_and_get_next_pointer] to allow the extension to reserve data for the given number of views.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("_prepare_view_configuration")
	@:argMeta(0, ":meta"("int32"))
	public function _prepare_view_configuration(@:meta("int32") view_count:Int):Void;
	/**
		Called to allow an extension to print additional information about its view configuration, if applicable. This will only be called if verbose output is enabled.
	**/
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(998575451)
	@:hash_compatibility(null)
	@:nativeName("_print_view_configuration_info")
	@:argMeta(0, ":meta"("int32"))
	public function _print_view_configuration_info(@:meta("int32") view:Int):Void;
	/**
		Returns the number of composition layers this extension wrapper provides via [method _get_composition_layer].
		This will only be called if the extension previously registered itself with [method OpenXRAPIExtension.register_composition_layer_provider].
		[b]Note:[/b] This virtual method will be called on the render thread. Additionally, the data it returns will be used shortly after this method is called, so it needs to remain valid until the next time [method _on_pre_render] runs.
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
		[b]Note:[/b] This virtual method will be called on the render thread. Additionally, the data it returns will be used shortly after this method is called, so it needs to remain valid until the next time [method _on_pre_render] runs.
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
		[b]Note:[/b] This virtual method will be called on the render thread. Additionally, the data it returns will be used shortly after this method is called, so it needs to remain valid until the next time [method _on_pre_render] runs.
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
	@:hash(309044627)
	@:hash_compatibility([3218959716.])
	@:nativeName("_on_register_metadata")
	public function _on_register_metadata(interaction_profile_metadata:godot.OpenXRInteractionProfileMetadata):Void;
	/**
		Called before the OpenXR instance is created.
		[b]Note:[/b] This virtual method will be called on the main thread, however, it will be called [i]before[/i] OpenXR becomes involved in rendering, so it is safe to write to data that will be used by the render thread.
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
		[b]Note:[/b] This virtual method will be called on the main thread, however, it will be called [i]before[/i] OpenXR becomes involved in rendering, so it is safe to write to data that will be used by the render thread.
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
		[b]Note:[/b] This virtual method will be called on the main thread, however, it will be called [i]after[/i] OpenXR is done being involved in rendering, so it is safe to write to data that was used by the render thread.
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
		[b]Note:[/b] This virtual method will be called on the main thread, however, it will be called [i]before[/i] OpenXR becomes involved in rendering, so it is safe to write to data that will be used by the render thread.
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
		Called when OpenXR has performed its action sync.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("_on_sync_actions")
	public function _on_sync_actions():Void;
	/**
		Called right before the XR viewports begin their rendering step.
		[b]Note:[/b] This virtual method will be called on the render thread.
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
		[b]Note:[/b] This virtual method will be called on the render thread.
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
		[b]Note:[/b] This virtual method will be called on the render thread.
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
		[b]Note:[/b] This virtual method will be called on the render thread.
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
		[b]Note:[/b] This virtual method will be called on the main thread, however, it will be called [i]after[/i] OpenXR is done being involved in rendering, so it is safe to write to data that was used by the render thread.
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
		[b]Note:[/b] This virtual method will be called on the render thread.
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
		[b]Note:[/b] This cannot be called once OpenXR has been initialized.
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