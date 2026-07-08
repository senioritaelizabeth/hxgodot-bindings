/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	[OpenXRAPIExtension] makes OpenXR available for GDExtension. It provides the OpenXR API to GDExtension through the [method get_instance_proc_addr] method, and the OpenXR instance through [method get_instance].
	It also provides methods for querying the status of OpenXR initialization, and helper methods for ease of use of the API with GDExtension.
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(true) @:is_instantiable(true) @:api_type("core") @:is_resource(true) @:is_node(false) extern class OpenXRAPIExtension extends godot.RefCounted {
	public function new();
	/**
		Returns the version of OpenXR that was initialized. Only valid after the OpenXR instance has been created. See [url=https://registry.khronos.org/OpenXR/specs/1.1/html/xrspec.html#XR_MAKE_VERSION]XR_MAKE_VERSION[/url] for how the version is calculated.
	**/
	@:return_value_meta("uint64")
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2455072627.)
	@:hash_compatibility(null)
	@:nativeName("get_openxr_version")
	public function get_openxr_version():Int;
	/**
		Returns the [url=https://registry.khronos.org/OpenXR/specs/1.0/man/html/XrInstance.html]XrInstance[/url] created during the initialization of the OpenXR API.
	**/
	@:return_value_meta("uint64")
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2455072627.)
	@:hash_compatibility(null)
	@:nativeName("get_instance")
	public function get_instance():Int;
	/**
		Returns the ID of the system, which is an [url=https://registry.khronos.org/OpenXR/specs/1.0/man/html/XrSystemId.html]XrSystemId[/url] cast to an integer.
	**/
	@:return_value_meta("uint64")
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2455072627.)
	@:hash_compatibility(null)
	@:nativeName("get_system_id")
	public function get_system_id():Int;
	/**
		Returns the OpenXR session, which is an [url=https://registry.khronos.org/OpenXR/specs/1.0/man/html/XrSession.html]XrSession[/url] cast to an integer.
	**/
	@:return_value_meta("uint64")
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2455072627.)
	@:hash_compatibility(null)
	@:nativeName("get_session")
	public function get_session():Int;
	/**
		Returns [code]true[/code] if the provided [url=https://registry.khronos.org/OpenXR/specs/1.0/man/html/XrResult.html]XrResult[/url] (cast to an integer) is successful. Otherwise returns [code]false[/code] and prints the [url=https://registry.khronos.org/OpenXR/specs/1.0/man/html/XrResult.html]XrResult[/url] converted to a string, with the specified additional information.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3886436197.)
	@:hash_compatibility(null)
	@:nativeName("xr_result")
	@:argMeta(0, ":meta"("uint64"))
	public function xr_result(@:meta("uint64") result:Int, format:String, args:GodotArray):Bool;
	/**
		Returns [code]true[/code] if OpenXR is enabled.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(true)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2703660260.)
	@:hash_compatibility(null)
	@:nativeName("openxr_is_enabled")
	public static function openxr_is_enabled(check_run_in_editor:Bool):Bool;
	/**
		Returns the function pointer of the OpenXR function with the specified name, cast to an integer. If the function with the given name does not exist, the method returns [code]0[/code].
		[b]Note:[/b] [code]openxr/util.h[/code] contains utility macros for acquiring OpenXR functions, e.g. [code]GDEXTENSION_INIT_XR_FUNC_V(xrCreateAction)[/code].
	**/
	@:return_value_meta("uint64")
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1597066294)
	@:hash_compatibility(null)
	@:nativeName("get_instance_proc_addr")
	public function get_instance_proc_addr(name:String):Int;
	/**
		Returns an error string for the given [url=https://registry.khronos.org/OpenXR/specs/1.0/man/html/XrResult.html]XrResult[/url].
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(990163283)
	@:hash_compatibility(null)
	@:nativeName("get_error_string")
	@:argMeta(0, ":meta"("uint64"))
	public function get_error_string(@:meta("uint64") result:Int):String;
	/**
		Returns the name of the specified swapchain format.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(990163283)
	@:hash_compatibility(null)
	@:nativeName("get_swapchain_format_name")
	@:argMeta(0, ":meta"("int64"))
	public function get_swapchain_format_name(@:meta("int64") swapchain_format:Int):String;
	/**
		Set the object name of an OpenXR object, used for debug output. [param object_type] must be a valid OpenXR [code]XrObjectType[/code] enum and [param object_handle] must be a valid OpenXR object handle.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2285447957.)
	@:hash_compatibility(null)
	@:nativeName("set_object_name")
	@:argMeta(0, ":meta"("int64"))
	@:argMeta(1, ":meta"("uint64"))
	public function set_object_name(@:meta("int64") object_type:Int, @:meta("uint64") object_handle:Int, object_name:String):Void;
	/**
		Begins a new debug label region, this label will be reported in debug messages for any calls following this until [method end_debug_label_region] is called. Debug labels can be stacked.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(83702148)
	@:hash_compatibility(null)
	@:nativeName("begin_debug_label_region")
	public function begin_debug_label_region(label_name:String):Void;
	/**
		Marks the end of a debug label region. Removes the latest debug label region added by calling [method begin_debug_label_region].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("end_debug_label_region")
	public function end_debug_label_region():Void;
	/**
		Inserts a debug label, this label is reported in any debug message resulting from the OpenXR calls that follows, until any of [method begin_debug_label_region], [method end_debug_label_region], or [method insert_debug_label] is called.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(83702148)
	@:hash_compatibility(null)
	@:nativeName("insert_debug_label")
	public function insert_debug_label(label_name:String):Void;
	/**
		Returns the number of views. It is usually two, one for each eye, but may differ with different view configurations.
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
		Returns the view configuration type, which is an [url=https://registry.khronos.org/OpenXR/specs/1.0/man/html/XrViewConfigurationType.html]XrViewConfigurationType[/url] cast to an integer.
	**/
	@:return_value_meta("uint64")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_view_configuration")
	public function get_view_configuration():Int;
	/**
		Returns [code]true[/code] if OpenXR is initialized.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2240911060.)
	@:hash_compatibility(null)
	@:nativeName("is_initialized")
	public function is_initialized():Bool;
	/**
		Returns [code]true[/code] if OpenXR is running ([url=https://registry.khronos.org/OpenXR/specs/1.0/man/html/xrBeginSession.html]xrBeginSession[/url] was successfully called and the swapchains were created).
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2240911060.)
	@:hash_compatibility(null)
	@:nativeName("is_running")
	public function is_running():Bool;
	/**
		Returns the play space, which is an [url=https://registry.khronos.org/OpenXR/specs/1.0/man/html/XrSpace.html]XrSpace[/url] cast to an integer.
	**/
	@:return_value_meta("uint64")
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2455072627.)
	@:hash_compatibility(null)
	@:nativeName("get_play_space")
	public function get_play_space():Int;
	/**
		Returns the predicted display timing for the current frame.
	**/
	@:return_value_meta("int64")
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2455072627.)
	@:hash_compatibility(null)
	@:nativeName("get_predicted_display_time")
	public function get_predicted_display_time():Int;
	/**
		Returns the predicted display timing for the next frame.
	**/
	@:return_value_meta("int64")
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2455072627.)
	@:hash_compatibility(null)
	@:nativeName("get_next_frame_time")
	public function get_next_frame_time():Int;
	/**
		Returns [code]true[/code] if OpenXR is initialized for rendering with an XR viewport.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2240911060.)
	@:hash_compatibility(null)
	@:nativeName("can_render")
	public function can_render():Bool;
	/**
		Returns the [RID] corresponding to an [code]Action[/code] of a matching name, optionally limited to a specified action set.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4106179378.)
	@:hash_compatibility(null)
	@:nativeName("find_action")
	public function find_action(name:String, action_set:godot.RID):godot.RID;
	/**
		Returns the corresponding [code]XrAction[/code] OpenXR handle for the given action RID.
	**/
	@:return_value_meta("uint64")
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3917799429.)
	@:hash_compatibility(null)
	@:nativeName("action_get_handle")
	public function action_get_handle(action:godot.RID):Int;
	/**
		Returns the corresponding [code]XRHandTrackerEXT[/code] handle for the given hand index value.
	**/
	@:return_value_meta("uint64")
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3744713108.)
	@:hash_compatibility(null)
	@:nativeName("get_hand_tracker")
	@:argMeta(0, ":meta"("int32"))
	public function get_hand_tracker(@:meta("int32") hand_index:Int):Int;
	/**
		Registers the given extension as a composition layer provider.
		[b]Note:[/b] This cannot be called after the OpenXR session has started. However, it can be called in [method OpenXRExtensionWrapper._on_session_created].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1477360496)
	@:hash_compatibility([1997997368])
	@:nativeName("register_composition_layer_provider")
	public function register_composition_layer_provider(extension:godot.OpenXRExtensionWrapper):Void;
	/**
		Unregisters the given extension as a composition layer provider.
		[b]Note:[/b] This cannot be called while the OpenXR session is still running.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1477360496)
	@:hash_compatibility([1997997368])
	@:nativeName("unregister_composition_layer_provider")
	public function unregister_composition_layer_provider(extension:godot.OpenXRExtensionWrapper):Void;
	/**
		Registers the given extension as a provider of additional data structures to projections views.
		[b]Note:[/b] This cannot be called after the OpenXR session has started. However, it can be called in [method OpenXRExtensionWrapper._on_session_created].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1477360496)
	@:hash_compatibility([1997997368])
	@:nativeName("register_projection_views_extension")
	public function register_projection_views_extension(extension:godot.OpenXRExtensionWrapper):Void;
	/**
		Unregisters the given extension as a provider of additional data structures to projections views.
		[b]Note:[/b] This cannot be called while the OpenXR session is still running.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1477360496)
	@:hash_compatibility([1997997368])
	@:nativeName("unregister_projection_views_extension")
	public function unregister_projection_views_extension(extension:godot.OpenXRExtensionWrapper):Void;
	/**
		Registers the given extension as modifying frame info via the [method OpenXRExtensionWrapper._set_frame_wait_info_and_get_next_pointer], [method OpenXRExtensionWrapper._set_view_locate_info_and_get_next_pointer], or [method OpenXRExtensionWrapper._set_frame_end_info_and_get_next_pointer] virtual methods.
		[b]Note:[/b] This cannot be called after the OpenXR session has started. However, it can be called in [method OpenXRExtensionWrapper._on_session_created].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1477360496)
	@:hash_compatibility(null)
	@:nativeName("register_frame_info_extension")
	public function register_frame_info_extension(extension:godot.OpenXRExtensionWrapper):Void;
	/**
		Unregisters the given extension as modifying frame info.
		[b]Note:[/b] This cannot be called while the OpenXR session is still running.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1477360496)
	@:hash_compatibility(null)
	@:nativeName("unregister_frame_info_extension")
	public function unregister_frame_info_extension(extension:godot.OpenXRExtensionWrapper):Void;
	/**
		Registers the given extension as modifying [code]XrCompositionLayerProjection[/code] via the [method OpenXRExtensionWrapper._set_projection_layer_and_get_next_pointer] virtual method.
		[b]Note:[/b] This cannot be called after the OpenXR session has started. However, it can be called in [method OpenXRExtensionWrapper._on_session_created].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1477360496)
	@:hash_compatibility(null)
	@:nativeName("register_projection_layer_extension")
	public function register_projection_layer_extension(extension:godot.OpenXRExtensionWrapper):Void;
	/**
		Unregisters the given extension as modifying [code]XrCompositionLayerProjection[/code].
		[b]Note:[/b] This cannot be called while the OpenXR session is still running.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1477360496)
	@:hash_compatibility(null)
	@:nativeName("unregister_projection_layer_extension")
	public function unregister_projection_layer_extension(extension:godot.OpenXRExtensionWrapper):Void;
	/**
		Returns the near boundary value of the camera frustum.
		[b]Note:[/b] This is only accessible in the render thread.
	**/
	@:return_value_meta("double")
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(191475506)
	@:hash_compatibility(null)
	@:nativeName("get_render_state_z_near")
	public function get_render_state_z_near():Float;
	/**
		Returns the far boundary value of the camera frustum.
		[b]Note:[/b] This is only accessible in the render thread.
	**/
	@:return_value_meta("double")
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(191475506)
	@:hash_compatibility(null)
	@:nativeName("get_render_state_z_far")
	public function get_render_state_z_far():Float;
	/**
		Sets the render target of the velocity texture.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2722037293.)
	@:hash_compatibility(null)
	@:nativeName("set_velocity_texture")
	public function set_velocity_texture(render_target:godot.RID):Void;
	/**
		Sets the render target of the velocity depth texture.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2722037293.)
	@:hash_compatibility(null)
	@:nativeName("set_velocity_depth_texture")
	public function set_velocity_depth_texture(render_target:godot.RID):Void;
	/**
		Sets the target size of the velocity and velocity depth textures.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1130785943)
	@:hash_compatibility(null)
	@:nativeName("set_velocity_target_size")
	public function set_velocity_target_size(target_size:godot.Vector2i):Void;
	/**
		Returns an array of supported swapchain formats.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3851388692.)
	@:hash_compatibility(null)
	@:nativeName("get_supported_swapchain_formats")
	public function get_supported_swapchain_formats():godot.PackedInt64Array;
	/**
		Returns a pointer to a new swapchain created using the provided parameters.
	**/
	@:return_value_meta("uint64")
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2162228999.)
	@:hash_compatibility(null)
	@:nativeName("openxr_swapchain_create")
	@:argMeta(0, ":meta"("uint64"))
	@:argMeta(1, ":meta"("uint64"))
	@:argMeta(2, ":meta"("int64"))
	@:argMeta(3, ":meta"("uint32"))
	@:argMeta(4, ":meta"("uint32"))
	@:argMeta(5, ":meta"("uint32"))
	@:argMeta(6, ":meta"("uint32"))
	public function openxr_swapchain_create(@:meta("uint64") create_flags:Int, @:meta("uint64") usage_flags:Int, @:meta("int64") swapchain_format:Int, @:meta("uint32") width:Int, @:meta("uint32") height:Int, @:meta("uint32") sample_count:Int, @:meta("uint32") array_size:Int):Int;
	/**
		Destroys the provided swapchain and frees it from memory.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("openxr_swapchain_free")
	@:argMeta(0, ":meta"("uint64"))
	public function openxr_swapchain_free(@:meta("uint64") swapchain:Int):Void;
	/**
		Returns the [code]XrSwapchain[/code] handle of the provided swapchain.
	**/
	@:return_value_meta("uint64")
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3744713108.)
	@:hash_compatibility(null)
	@:nativeName("openxr_swapchain_get_swapchain")
	@:argMeta(0, ":meta"("uint64"))
	public function openxr_swapchain_get_swapchain(@:meta("uint64") swapchain:Int):Int;
	/**
		Acquires the image of the provided swapchain.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("openxr_swapchain_acquire")
	@:argMeta(0, ":meta"("uint64"))
	public function openxr_swapchain_acquire(@:meta("uint64") swapchain:Int):Void;
	/**
		Returns the RID of the provided swapchain's image.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(937000113)
	@:hash_compatibility(null)
	@:nativeName("openxr_swapchain_get_image")
	@:argMeta(0, ":meta"("uint64"))
	public function openxr_swapchain_get_image(@:meta("uint64") swapchain:Int):godot.RID;
	/**
		Releases the image of the provided swapchain.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("openxr_swapchain_release")
	@:argMeta(0, ":meta"("uint64"))
	public function openxr_swapchain_release(@:meta("uint64") swapchain:Int):Void;
	/**
		Returns a pointer to the render state's [code]XrCompositionLayerProjection[/code] struct.
		[b]Note:[/b] This method should only be called from the rendering thread.
	**/
	@:return_value_meta("uint64")
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2455072627.)
	@:hash_compatibility(null)
	@:nativeName("get_projection_layer")
	public function get_projection_layer():Int;
	/**
		Sets the render region to [param render_region], overriding the normal render target's rect.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1763793166)
	@:hash_compatibility(null)
	@:nativeName("set_render_region")
	public function set_render_region(render_region:godot.Rect2i):Void;
	/**
		If set to [code]true[/code], an OpenXR extension is loaded which is capable of emulating the [constant XRInterface.XR_ENV_BLEND_MODE_ALPHA_BLEND] blend mode.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_emulate_environment_blend_mode_alpha_blend")
	public function set_emulate_environment_blend_mode_alpha_blend(enabled:Bool):Void;
	/**
		Returns [enum OpenXRAPIExtension.OpenXRAlphaBlendModeSupport] denoting if [constant XRInterface.XR_ENV_BLEND_MODE_ALPHA_BLEND] is really supported, emulated or not supported at all.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1579290861)
	@:hash_compatibility(null)
	@:nativeName("is_environment_blend_mode_alpha_supported")
	public function is_environment_blend_mode_alpha_supported():godot.OpenXRAPIExtension_OpenXRAlphaBlendModeSupport;
	/**
		Request the recommended resolution from the OpenXR runtime and update the main swapchain size if it has changed.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("update_main_swapchain_size")
	public function update_main_swapchain_size():Void;
}