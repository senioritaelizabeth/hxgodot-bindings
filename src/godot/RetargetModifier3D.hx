/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	Retrieves the pose (or global pose) relative to the parent Skeleton's rest in model space and transfers it to the child Skeleton.
	This modifier rewrites the pose of the child skeleton directly in the parent skeleton's update process. This means that it overwrites the mapped bone pose set in the normal process on the target skeleton. If you want to set the target skeleton bone pose after retargeting, you will need to add a [SkeletonModifier3D] child to the target skeleton and thereby modify the pose.
	[b]Note:[/b] When the [member use_global_pose] is enabled, even if it is an unmapped bone, it can cause visual problems because the global pose is applied ignoring the parent bone's pose [b]if it has mapped bone children[/b]. See also [member use_global_pose].
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(false) @:is_instantiable(true) @:api_type("core") @:is_resource(false) @:is_node(true) extern class RetargetModifier3D extends godot.SkeletonModifier3D {
	public function new();
#if use_properties
	/**
		[SkeletonProfile] for retargeting bones with names matching the bone list.
	**/
	@:index(null)
	@:getter("get_profile")
	@:setter("set_profile")
	public var profile(get, set) : godot.SkeletonProfile;
#else

	/**
		[SkeletonProfile] for retargeting bones with names matching the bone list.
	**/
	@:index(null)
	@:getter("get_profile")
	@:setter("set_profile")
	public var profile : godot.SkeletonProfile;
#end
#if use_properties
	/**
		If [code]false[/code], in case the target skeleton has fewer bones than the source skeleton, the source bone parent's transform will be ignored.
		Instead, it is possible to retarget between models with different body shapes, and position, rotation, and scale can be retargeted separately.
		If [code]true[/code], retargeting is performed taking into account global pose.
		In case the target skeleton has fewer bones than the source skeleton, the source bone parent's transform is taken into account. However, bone length between skeletons must match exactly, if not, the bones will be forced to expand or shrink.
		This is useful for using dummy bone with length [code]0[/code] to match postures when retargeting between models with different number of bones.
	**/
	@:index(null)
	@:getter("is_using_global_pose")
	@:setter("set_use_global_pose")
	public var use_global_pose(get, set) : Bool;
#else

	/**
		If [code]false[/code], in case the target skeleton has fewer bones than the source skeleton, the source bone parent's transform will be ignored.
		Instead, it is possible to retarget between models with different body shapes, and position, rotation, and scale can be retargeted separately.
		If [code]true[/code], retargeting is performed taking into account global pose.
		In case the target skeleton has fewer bones than the source skeleton, the source bone parent's transform is taken into account. However, bone length between skeletons must match exactly, if not, the bones will be forced to expand or shrink.
		This is useful for using dummy bone with length [code]0[/code] to match postures when retargeting between models with different number of bones.
	**/
	@:index(null)
	@:getter("is_using_global_pose")
	@:setter("set_use_global_pose")
	public var use_global_pose : Bool;
#end
#if !use_properties
	/**
		Flags to control the process of the transform elements individually when [member use_global_pose] is disabled.
	**/
	@:index(null)
	@:getter("get_enable_flags")
	@:setter("set_enable_flags")
	public var enable : Int;
#end
#if use_properties
	public extern inline function set_profile(v: godot.SkeletonProfile): godot.SkeletonProfile {
		set_profile_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3870374136.)
	@:hash_compatibility(null)
	@:nativeName("set_profile")
	@:native("set_profile")
	public function set_profile_impl(profile:godot.SkeletonProfile):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3870374136.)
	@:hash_compatibility(null)
	@:nativeName("set_profile")
	public function set_profile(profile:godot.SkeletonProfile):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4291782652.)
	@:hash_compatibility(null)
	@:nativeName("get_profile")
	public function get_profile():godot.SkeletonProfile;
#if use_properties
	public extern inline function set_use_global_pose(v: Bool): Bool {
		set_use_global_pose_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_use_global_pose")
	@:native("set_use_global_pose")
	public function set_use_global_pose_impl(use_global_pose:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_use_global_pose")
	public function set_use_global_pose(use_global_pose:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_using_global_pose")
	@:native("is_using_global_pose")
	public function get_use_global_pose():Bool;
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2687954213.)
	@:hash_compatibility(null)
	@:nativeName("set_enable_flags")
	public function set_enable_flags(enable_flags:godot.RetargetModifier3D_TransformFlag):Void;
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(358995420)
	@:hash_compatibility(null)
	@:nativeName("get_enable_flags")
	public function get_enable_flags():godot.RetargetModifier3D_TransformFlag;
	/**
		Sets [constant TRANSFORM_FLAG_POSITION] into [member enable].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_position_enabled")
	public function set_position_enabled(enabled:Bool):Void;
	/**
		Returns [code]true[/code] if [member enable] has [constant TRANSFORM_FLAG_POSITION].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_position_enabled")
	public function is_position_enabled():Bool;
	/**
		Sets [constant TRANSFORM_FLAG_ROTATION] into [member enable].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_rotation_enabled")
	public function set_rotation_enabled(enabled:Bool):Void;
	/**
		Returns [code]true[/code] if [member enable] has [constant TRANSFORM_FLAG_ROTATION].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_rotation_enabled")
	public function is_rotation_enabled():Bool;
	/**
		Sets [constant TRANSFORM_FLAG_SCALE] into [member enable].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_scale_enabled")
	public function set_scale_enabled(enabled:Bool):Void;
	/**
		Returns [code]true[/code] if [member enable] has [constant TRANSFORM_FLAG_SCALE].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_scale_enabled")
	public function is_scale_enabled():Bool;
}