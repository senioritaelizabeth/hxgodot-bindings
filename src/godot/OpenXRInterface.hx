/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	The OpenXR interface allows Godot to interact with OpenXR runtimes and make it possible to create XR experiences and games.
	Due to the needs of OpenXR this interface works slightly different than other plugin based XR interfaces. It needs to be initialized when Godot starts. You need to enable OpenXR, settings for this can be found in your games project settings under the XR heading. You do need to mark a viewport for use with XR in order for Godot to know which render result should be output to the headset.
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(true) @:is_instantiable(true) @:api_type("core") @:is_resource(true) @:is_node(false) extern class OpenXRInterface extends godot.XRInterface {
	public function new();
#if use_properties
	/**
		The display refresh rate for the current HMD. Only functional if this feature is supported by the OpenXR runtime and after the interface has been initialized.
	**/
	@:index(null)
	@:getter("get_display_refresh_rate")
	@:setter("set_display_refresh_rate")
	public var display_refresh_rate(get, set) : Float;
#else

	/**
		The display refresh rate for the current HMD. Only functional if this feature is supported by the OpenXR runtime and after the interface has been initialized.
	**/
	@:index(null)
	@:getter("get_display_refresh_rate")
	@:setter("set_display_refresh_rate")
	public var display_refresh_rate : Float;
#end
#if use_properties
	/**
		The render size multiplier for the current HMD. Must be set before the interface has been initialized.
	**/
	@:index(null)
	@:getter("get_render_target_size_multiplier")
	@:setter("set_render_target_size_multiplier")
	public var render_target_size_multiplier(get, set) : Float;
#else

	/**
		The render size multiplier for the current HMD. Must be set before the interface has been initialized.
	**/
	@:index(null)
	@:getter("get_render_target_size_multiplier")
	@:setter("set_render_target_size_multiplier")
	public var render_target_size_multiplier : Float;
#end
#if use_properties
	/**
		The foveation level, from [code]0[/code] (off) to [code]3[/code] (high). The interface must be initialized before this is accessible.
	**/
	@:index(null)
	@:getter("get_foveation_level")
	@:setter("set_foveation_level")
	public var foveation_level(get, set) : Int;
#else

	/**
		The foveation level, from [code]0[/code] (off) to [code]3[/code] (high). The interface must be initialized before this is accessible.
	**/
	@:index(null)
	@:getter("get_foveation_level")
	@:setter("set_foveation_level")
	public var foveation_level : Int;
#end
#if use_properties
	/**
		If [code]true[/code], enables dynamic foveation adjustment. The interface must be initialized before this is accessible. If enabled, foveation will automatically be adjusted between low and [member foveation_level].
	**/
	@:index(null)
	@:getter("get_foveation_dynamic")
	@:setter("set_foveation_dynamic")
	public var foveation_dynamic(get, set) : Bool;
#else

	/**
		If [code]true[/code], enables dynamic foveation adjustment. The interface must be initialized before this is accessible. If enabled, foveation will automatically be adjusted between low and [member foveation_level].
	**/
	@:index(null)
	@:getter("get_foveation_dynamic")
	@:setter("set_foveation_dynamic")
	public var foveation_dynamic : Bool;
#end
#if use_properties
	/**
		If [code]true[/code], enables subsampled images with foveation, which can provide a performance boost on Vulkan.
	**/
	@:index(null)
	@:getter("get_foveation_with_subsampled_images")
	@:setter("set_foveation_with_subsampled_images")
	public var foveation_with_subsampled_images(get, set) : Bool;
#else

	/**
		If [code]true[/code], enables subsampled images with foveation, which can provide a performance boost on Vulkan.
	**/
	@:index(null)
	@:getter("get_foveation_with_subsampled_images")
	@:setter("set_foveation_with_subsampled_images")
	public var foveation_with_subsampled_images : Bool;
#end
#if use_properties
	/**
		The minimum radius around the focal point where full quality is guaranteed if VRS is used as a percentage of screen size.
		[b]Note:[/b] Mobile and Forward+ renderers only. Requires [member Viewport.vrs_mode] to be set to [constant Viewport.VRS_XR].
	**/
	@:index(null)
	@:getter("get_vrs_min_radius")
	@:setter("set_vrs_min_radius")
	public var vrs_min_radius(get, set) : Float;
#else

	/**
		The minimum radius around the focal point where full quality is guaranteed if VRS is used as a percentage of screen size.
		[b]Note:[/b] Mobile and Forward+ renderers only. Requires [member Viewport.vrs_mode] to be set to [constant Viewport.VRS_XR].
	**/
	@:index(null)
	@:getter("get_vrs_min_radius")
	@:setter("set_vrs_min_radius")
	public var vrs_min_radius : Float;
#end
#if use_properties
	/**
		The strength used to calculate the VRS density map. The greater this value, the more noticeable VRS is. This improves performance at the cost of quality.
		[b]Note:[/b] Mobile and Forward+ renderers only. Requires [member Viewport.vrs_mode] to be set to [constant Viewport.VRS_XR].
	**/
	@:index(null)
	@:getter("get_vrs_strength")
	@:setter("set_vrs_strength")
	public var vrs_strength(get, set) : Float;
#else

	/**
		The strength used to calculate the VRS density map. The greater this value, the more noticeable VRS is. This improves performance at the cost of quality.
		[b]Note:[/b] Mobile and Forward+ renderers only. Requires [member Viewport.vrs_mode] to be set to [constant Viewport.VRS_XR].
	**/
	@:index(null)
	@:getter("get_vrs_strength")
	@:setter("set_vrs_strength")
	public var vrs_strength : Float;
#end
	/**
		Returns the current state of our OpenXR session.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(896364779)
	@:hash_compatibility(null)
	@:nativeName("get_session_state")
	public function get_session_state():godot.OpenXRInterface_SessionState;
	/**
		Returns [code]true[/code] if OpenXR's user presence extension is supported and enabled.
		[b]Note:[/b] This only returns a valid value after OpenXR has been initialized.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_user_presence_supported")
	public function is_user_presence_supported():Bool;
	/**
		Returns [code]true[/code] if system has detected the presence of a user in the XR experience.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_user_present")
	public function is_user_present():Bool;
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1740695150)
	@:hash_compatibility(null)
	@:nativeName("get_display_refresh_rate")
	public function get_display_refresh_rate():Float;
#if use_properties
	public extern inline function set_display_refresh_rate(v: Float): Float {
		set_display_refresh_rate_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_display_refresh_rate")
	@:native("set_display_refresh_rate")
	@:argMeta(0, ":meta"("float"))
	public function set_display_refresh_rate_impl(@:meta("float") refresh_rate:Float):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_display_refresh_rate")
	@:argMeta(0, ":meta"("float"))
	public function set_display_refresh_rate(@:meta("float") refresh_rate:Float):Void;

#end
	@:return_value_meta("double")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1740695150)
	@:hash_compatibility(null)
	@:nativeName("get_render_target_size_multiplier")
	public function get_render_target_size_multiplier():Float;
#if use_properties
	public extern inline function set_render_target_size_multiplier(v: Float): Float {
		set_render_target_size_multiplier_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_render_target_size_multiplier")
	@:native("set_render_target_size_multiplier")
	@:argMeta(0, ":meta"("double"))
	public function set_render_target_size_multiplier_impl(@:meta("double") multiplier:Float):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_render_target_size_multiplier")
	@:argMeta(0, ":meta"("double"))
	public function set_render_target_size_multiplier(@:meta("double") multiplier:Float):Void;

#end
	/**
		Returns [code]true[/code] if OpenXR's foveation extension is supported. The interface must be initialized before this returns a valid value.
		[b]Note:[/b] When using the Vulkan rendering driver, [member Viewport.vrs_mode] must be set to [constant Viewport.VRS_XR] to support foveation.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_foveation_supported")
	public function is_foveation_supported():Bool;
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_foveation_level")
	public function get_foveation_level():Int;
#if use_properties
	public extern inline function set_foveation_level(v: Int): Int {
		set_foveation_level_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_foveation_level")
	@:native("set_foveation_level")
	@:argMeta(0, ":meta"("int32"))
	public function set_foveation_level_impl(@:meta("int32") foveation_level:Int):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_foveation_level")
	@:argMeta(0, ":meta"("int32"))
	public function set_foveation_level(@:meta("int32") foveation_level:Int):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("get_foveation_dynamic")
	public function get_foveation_dynamic():Bool;
#if use_properties
	public extern inline function set_foveation_dynamic(v: Bool): Bool {
		set_foveation_dynamic_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_foveation_dynamic")
	@:native("set_foveation_dynamic")
	public function set_foveation_dynamic_impl(foveation_dynamic:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_foveation_dynamic")
	public function set_foveation_dynamic(foveation_dynamic:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("get_foveation_with_subsampled_images")
	public function get_foveation_with_subsampled_images():Bool;
#if use_properties
	public extern inline function set_foveation_with_subsampled_images(v: Bool): Bool {
		set_foveation_with_subsampled_images_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_foveation_with_subsampled_images")
	@:native("set_foveation_with_subsampled_images")
	public function set_foveation_with_subsampled_images_impl(enabled:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_foveation_with_subsampled_images")
	public function set_foveation_with_subsampled_images(enabled:Bool):Void;

#end
	/**
		Returns [code]true[/code] if the given action set is active.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3927539163.)
	@:hash_compatibility(null)
	@:nativeName("is_action_set_active")
	public function is_action_set_active(name:String):Bool;
	/**
		Sets the given action set as active or inactive.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2678287736.)
	@:hash_compatibility(null)
	@:nativeName("set_action_set_active")
	public function set_action_set_active(name:String, active:Bool):Void;
	/**
		Returns a list of action sets registered with Godot (loaded from the action map at runtime).
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3995934104.)
	@:hash_compatibility(null)
	@:nativeName("get_action_sets")
	public function get_action_sets():GodotArray;
	/**
		Returns a list of display refresh rates supported by the current HMD. Only returned if this feature is supported by the OpenXR runtime and after the interface has been initialized.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3995934104.)
	@:hash_compatibility(null)
	@:nativeName("get_available_display_refresh_rates")
	public function get_available_display_refresh_rates():GodotArray;
	/**
		If handtracking is enabled and motion range is supported, sets the currently configured motion range for [param hand] to [param motion_range].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(855158159)
	@:hash_compatibility(null)
	@:nativeName("set_motion_range")
	public function set_motion_range(hand:godot.OpenXRInterface_Hand, motion_range:godot.OpenXRInterface_HandMotionRange):Void;
	/**
		If handtracking is enabled and motion range is supported, gets the currently configured motion range for [param hand].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3955838114.)
	@:hash_compatibility(null)
	@:nativeName("get_motion_range")
	public function get_motion_range(hand:godot.OpenXRInterface_Hand):godot.OpenXRInterface_HandMotionRange;
	/**
		If handtracking is enabled and hand tracking source is supported, gets the source of the hand tracking data for [param hand].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4092421202.)
	@:hash_compatibility(null)
	@:nativeName("get_hand_tracking_source")
	public function get_hand_tracking_source(hand:godot.OpenXRInterface_Hand):godot.OpenXRInterface_HandTrackedSource;
	/**
		If handtracking is enabled, returns flags that inform us of the validity of the tracking data.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(720567706)
	@:hash_compatibility(null)
	@:nativeName("get_hand_joint_flags")
	public function get_hand_joint_flags(hand:godot.OpenXRInterface_Hand, joint:godot.OpenXRInterface_HandJoints):godot.OpenXRInterface_HandJointFlags;
	/**
		If handtracking is enabled, returns the rotation of a joint ([param joint]) of a hand ([param hand]) as provided by OpenXR.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1974618321)
	@:hash_compatibility(null)
	@:nativeName("get_hand_joint_rotation")
	public function get_hand_joint_rotation(hand:godot.OpenXRInterface_Hand, joint:godot.OpenXRInterface_HandJoints):godot.Quaternion;
	/**
		If handtracking is enabled, returns the position of a joint ([param joint]) of a hand ([param hand]) as provided by OpenXR. This is relative to [XROrigin3D] without worldscale applied!
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3529194242.)
	@:hash_compatibility(null)
	@:nativeName("get_hand_joint_position")
	public function get_hand_joint_position(hand:godot.OpenXRInterface_Hand, joint:godot.OpenXRInterface_HandJoints):godot.Vector3;
	/**
		If handtracking is enabled, returns the radius of a joint ([param joint]) of a hand ([param hand]) as provided by OpenXR. This is without worldscale applied!
	**/
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(901522724)
	@:hash_compatibility(null)
	@:nativeName("get_hand_joint_radius")
	public function get_hand_joint_radius(hand:godot.OpenXRInterface_Hand, joint:godot.OpenXRInterface_HandJoints):Float;
	/**
		If handtracking is enabled, returns the linear velocity of a joint ([param joint]) of a hand ([param hand]) as provided by OpenXR. This is relative to [XROrigin3D] without worldscale applied!
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3529194242.)
	@:hash_compatibility(null)
	@:nativeName("get_hand_joint_linear_velocity")
	public function get_hand_joint_linear_velocity(hand:godot.OpenXRInterface_Hand, joint:godot.OpenXRInterface_HandJoints):godot.Vector3;
	/**
		If handtracking is enabled, returns the angular velocity of a joint ([param joint]) of a hand ([param hand]) as provided by OpenXR. This is relative to [XROrigin3D]!
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3529194242.)
	@:hash_compatibility(null)
	@:nativeName("get_hand_joint_angular_velocity")
	public function get_hand_joint_angular_velocity(hand:godot.OpenXRInterface_Hand, joint:godot.OpenXRInterface_HandJoints):godot.Vector3;
	/**
		Returns [code]true[/code] if OpenXR's hand tracking is supported and enabled.
		[b]Note:[/b] This only returns a valid value after OpenXR has been initialized.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2240911060.)
	@:hash_compatibility(null)
	@:nativeName("is_hand_tracking_supported")
	public function is_hand_tracking_supported():Bool;
	/**
		Returns [code]true[/code] if OpenXR's hand interaction profile is supported and enabled.
		[b]Note:[/b] This only returns a valid value after OpenXR has been initialized.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_hand_interaction_supported")
	public function is_hand_interaction_supported():Bool;
	/**
		Returns the capabilities of the eye gaze interaction extension.
		[b]Note:[/b] This only returns a valid value after OpenXR has been initialized.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2240911060.)
	@:hash_compatibility(null)
	@:nativeName("is_eye_gaze_interaction_supported")
	public function is_eye_gaze_interaction_supported():Bool;
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1740695150)
	@:hash_compatibility(null)
	@:nativeName("get_vrs_min_radius")
	public function get_vrs_min_radius():Float;
#if use_properties
	public extern inline function set_vrs_min_radius(v: Float): Float {
		set_vrs_min_radius_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_vrs_min_radius")
	@:native("set_vrs_min_radius")
	@:argMeta(0, ":meta"("float"))
	public function set_vrs_min_radius_impl(@:meta("float") radius:Float):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_vrs_min_radius")
	@:argMeta(0, ":meta"("float"))
	public function set_vrs_min_radius(@:meta("float") radius:Float):Void;

#end
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1740695150)
	@:hash_compatibility(null)
	@:nativeName("get_vrs_strength")
	public function get_vrs_strength():Float;
#if use_properties
	public extern inline function set_vrs_strength(v: Float): Float {
		set_vrs_strength_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_vrs_strength")
	@:native("set_vrs_strength")
	@:argMeta(0, ":meta"("float"))
	public function set_vrs_strength_impl(@:meta("float") strength:Float):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_vrs_strength")
	@:argMeta(0, ":meta"("float"))
	public function set_vrs_strength(@:meta("float") strength:Float):Void;

#end
	/**
		Sets the CPU performance level of the OpenXR device.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2940842095.)
	@:hash_compatibility(null)
	@:nativeName("set_cpu_level")
	public function set_cpu_level(level:godot.OpenXRInterface_PerfSettingsLevel):Void;
	/**
		Sets the GPU performance level of the OpenXR device.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2940842095.)
	@:hash_compatibility(null)
	@:nativeName("set_gpu_level")
	public function set_gpu_level(level:godot.OpenXRInterface_PerfSettingsLevel):Void;
	/**
		Informs our OpenXR session has been started.
	**/
	@:signal
	@:nativeName("session_begun")
	public var session_begun : godot.Signal;
	/**
		Informs our OpenXR session is stopping.
	**/
	@:signal
	@:nativeName("session_stopping")
	public var session_stopping : godot.Signal;
	/**
		Informs our OpenXR session has been synchronized.
	**/
	@:signal
	@:nativeName("session_synchronized")
	public var session_synchronized : godot.Signal;
	/**
		Informs our OpenXR session now has focus, for example output is sent to the HMD and we're receiving XR input.
	**/
	@:signal
	@:nativeName("session_focussed")
	public var session_focussed : godot.Signal;
	/**
		Informs our OpenXR session is now visible, for example output is sent to the HMD but we don't receive XR input.
	**/
	@:signal
	@:nativeName("session_visible")
	public var session_visible : godot.Signal;
	/**
		Informs our OpenXR session is in the process of being lost.
	**/
	@:signal
	@:nativeName("session_loss_pending")
	public var session_loss_pending : godot.Signal;
	/**
		Informs our OpenXR instance is exiting.
	**/
	@:signal
	@:nativeName("instance_exiting")
	public var instance_exiting : godot.Signal;
	/**
		Informs the user queued a recenter of the player position.
	**/
	@:signal
	@:nativeName("pose_recentered")
	public var pose_recentered : godot.Signal;
	/**
		Signal arguments: (refresh_rate: float)
		
		Informs the user the HMD refresh rate has changed.
		[b]Note:[/b] Only emitted if XR runtime supports the refresh rate extension.
	**/
	@:signal
	@:nativeName("refresh_rate_changed")
	@:signal_arg(0, "refresh_rate", "float")
	public var refresh_rate_changed : godot.Signal;
	/**
		Signal arguments: (sub_domain: int, from_level: int, to_level: int)
		
		Informs the device CPU performance level has changed in the specified subdomain.
	**/
	@:signal
	@:nativeName("cpu_level_changed")
	@:signal_arg(0, "sub_domain", "int")
	@:signal_arg(1, "from_level", "int")
	@:signal_arg(2, "to_level", "int")
	public var cpu_level_changed : godot.Signal;
	/**
		Signal arguments: (sub_domain: int, from_level: int, to_level: int)
		
		Informs the device GPU performance level has changed in the specified subdomain.
	**/
	@:signal
	@:nativeName("gpu_level_changed")
	@:signal_arg(0, "sub_domain", "int")
	@:signal_arg(1, "from_level", "int")
	@:signal_arg(2, "to_level", "int")
	public var gpu_level_changed : godot.Signal;
	/**
		Signal arguments: (is_user_present: bool)
		
		Signal emitted when the user presence value changes.
		[b]Note:[/b] This signal will not be emitted during application startup and application shutdown. Developers should assume user presence is gained on startup and lost on shutdown.
	**/
	@:signal
	@:nativeName("user_presence_changed")
	@:signal_arg(0, "is_user_present", "bool")
	public var user_presence_changed : godot.Signal;
}