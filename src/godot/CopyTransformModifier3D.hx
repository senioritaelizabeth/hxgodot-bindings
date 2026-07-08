/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	Apply the copied transform of the bone set by [method BoneConstraint3D.set_reference_bone] to the bone set by [method BoneConstraint3D.set_apply_bone] with processing it with some masks and options.
	There are 4 ways to apply the transform, depending on the combination of [method set_relative] and [method set_additive].
	[b]Relative + Additive:[/b]
	- Extract reference pose relative to the rest and add it to the apply bone's pose.
	[b]Relative + Not Additive:[/b]
	- Extract reference pose relative to the rest and add it to the apply bone's rest.
	[b]Not Relative + Additive:[/b]
	- Extract reference pose absolutely and add it to the apply bone's pose.
	[b]Not Relative + Not Additive:[/b]
	- Extract reference pose absolutely and the apply bone's pose is replaced with it.
	[b]Note:[/b] Relative option is available only in the case [method BoneConstraint3D.get_reference_type] is [constant BoneConstraint3D.REFERENCE_TYPE_BONE]. See also [enum BoneConstraint3D.ReferenceType].
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(false) @:is_instantiable(true) @:api_type("core") @:is_resource(false) @:is_node(true) extern class CopyTransformModifier3D extends godot.BoneConstraint3D {
	public function new();
#if use_properties
	/**
		The number of settings in the modifier.
	**/
	@:index(null)
	@:getter("get_setting_count")
	@:setter("set_setting_count")
	public var setting_count(get, set) : Int;
#else

	/**
		The number of settings in the modifier.
	**/
	@:index(null)
	@:getter("get_setting_count")
	@:setter("set_setting_count")
	public var setting_count : Int;
#end
	/**
		Sets the flags to process the transform operations. If the flag is valid, the transform operation is processed.
		[b]Note:[/b] If the rotation is valid for only one axis, it respects the roll of the valid axis. If the rotation is valid for two axes, it discards the roll of the invalid axis.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2252507859.)
	@:hash_compatibility(null)
	@:nativeName("set_copy_flags")
	@:argMeta(0, ":meta"("int32"))
	public function set_copy_flags(@:meta("int32") index:Int, copy_flags:godot.CopyTransformModifier3D_TransformFlag):Void;
	/**
		Returns the copy flags of the setting at [param index].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1685185931)
	@:hash_compatibility(null)
	@:nativeName("get_copy_flags")
	@:argMeta(0, ":meta"("int32"))
	public function get_copy_flags(@:meta("int32") index:Int):godot.CopyTransformModifier3D_TransformFlag;
	/**
		Sets the flags to copy axes. If the flag is valid, the axis is copied.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2044211897)
	@:hash_compatibility(null)
	@:nativeName("set_axis_flags")
	@:argMeta(0, ":meta"("int32"))
	public function set_axis_flags(@:meta("int32") index:Int, axis_flags:godot.CopyTransformModifier3D_AxisFlag):Void;
	/**
		Returns the axis flags of the setting at [param index].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(992162046)
	@:hash_compatibility(null)
	@:nativeName("get_axis_flags")
	@:argMeta(0, ":meta"("int32"))
	public function get_axis_flags(@:meta("int32") index:Int):godot.CopyTransformModifier3D_AxisFlag;
	/**
		Sets the flags to inverte axes. If the flag is valid, the axis is copied.
		[b]Note:[/b] An inverted scale means an inverse number, not a negative scale. For example, inverting [code]2.0[/code] means [code]0.5[/code].
		[b]Note:[/b] An inverted rotation flips the elements of the quaternion. For example, a two-axis inversion will flip the roll of each axis, and a three-axis inversion will flip the final orientation. However, be aware that flipping only one axis may cause unintended rotation by the unflipped axes, due to the characteristics of the quaternion.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2044211897)
	@:hash_compatibility(null)
	@:nativeName("set_invert_flags")
	@:argMeta(0, ":meta"("int32"))
	public function set_invert_flags(@:meta("int32") index:Int, axis_flags:godot.CopyTransformModifier3D_AxisFlag):Void;
	/**
		Returns the invert flags of the setting at [param index].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(992162046)
	@:hash_compatibility(null)
	@:nativeName("get_invert_flags")
	@:argMeta(0, ":meta"("int32"))
	public function get_invert_flags(@:meta("int32") index:Int):godot.CopyTransformModifier3D_AxisFlag;
	/**
		If sets [param enabled] to [code]true[/code], the position will be copied.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(300928843)
	@:hash_compatibility(null)
	@:nativeName("set_copy_position")
	@:argMeta(0, ":meta"("int32"))
	public function set_copy_position(@:meta("int32") index:Int, enabled:Bool):Void;
	/**
		Returns [code]true[/code] if the copy flags has the flag for the position in the setting at [param index]. See also [method set_copy_flags].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1116898809)
	@:hash_compatibility(null)
	@:nativeName("is_position_copying")
	@:argMeta(0, ":meta"("int32"))
	public function is_position_copying(@:meta("int32") index:Int):Bool;
	/**
		If sets [param enabled] to [code]true[/code], the rotation will be copied.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(300928843)
	@:hash_compatibility(null)
	@:nativeName("set_copy_rotation")
	@:argMeta(0, ":meta"("int32"))
	public function set_copy_rotation(@:meta("int32") index:Int, enabled:Bool):Void;
	/**
		Returns [code]true[/code] if the copy flags has the flag for the rotation in the setting at [param index]. See also [method set_copy_flags].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1116898809)
	@:hash_compatibility(null)
	@:nativeName("is_rotation_copying")
	@:argMeta(0, ":meta"("int32"))
	public function is_rotation_copying(@:meta("int32") index:Int):Bool;
	/**
		If sets [param enabled] to [code]true[/code], the scale will be copied.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(300928843)
	@:hash_compatibility(null)
	@:nativeName("set_copy_scale")
	@:argMeta(0, ":meta"("int32"))
	public function set_copy_scale(@:meta("int32") index:Int, enabled:Bool):Void;
	/**
		Returns [code]true[/code] if the copy flags has the flag for the scale in the setting at [param index]. See also [method set_copy_flags].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1116898809)
	@:hash_compatibility(null)
	@:nativeName("is_scale_copying")
	@:argMeta(0, ":meta"("int32"))
	public function is_scale_copying(@:meta("int32") index:Int):Bool;
	/**
		If sets [param enabled] to [code]true[/code], the X-axis will be copied.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(300928843)
	@:hash_compatibility(null)
	@:nativeName("set_axis_x_enabled")
	@:argMeta(0, ":meta"("int32"))
	public function set_axis_x_enabled(@:meta("int32") index:Int, enabled:Bool):Void;
	/**
		Returns [code]true[/code] if the enable flags has the flag for the X-axis in the setting at [param index]. See also [method set_axis_flags].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1116898809)
	@:hash_compatibility(null)
	@:nativeName("is_axis_x_enabled")
	@:argMeta(0, ":meta"("int32"))
	public function is_axis_x_enabled(@:meta("int32") index:Int):Bool;
	/**
		If sets [param enabled] to [code]true[/code], the Y-axis will be copied.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(300928843)
	@:hash_compatibility(null)
	@:nativeName("set_axis_y_enabled")
	@:argMeta(0, ":meta"("int32"))
	public function set_axis_y_enabled(@:meta("int32") index:Int, enabled:Bool):Void;
	/**
		Returns [code]true[/code] if the enable flags has the flag for the Y-axis in the setting at [param index]. See also [method set_axis_flags].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1116898809)
	@:hash_compatibility(null)
	@:nativeName("is_axis_y_enabled")
	@:argMeta(0, ":meta"("int32"))
	public function is_axis_y_enabled(@:meta("int32") index:Int):Bool;
	/**
		If sets [param enabled] to [code]true[/code], the Z-axis will be copied.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(300928843)
	@:hash_compatibility(null)
	@:nativeName("set_axis_z_enabled")
	@:argMeta(0, ":meta"("int32"))
	public function set_axis_z_enabled(@:meta("int32") index:Int, enabled:Bool):Void;
	/**
		Returns [code]true[/code] if the enable flags has the flag for the Z-axis in the setting at [param index]. See also [method set_axis_flags].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1116898809)
	@:hash_compatibility(null)
	@:nativeName("is_axis_z_enabled")
	@:argMeta(0, ":meta"("int32"))
	public function is_axis_z_enabled(@:meta("int32") index:Int):Bool;
	/**
		If sets [param enabled] to [code]true[/code], the X-axis will be inverted.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(300928843)
	@:hash_compatibility(null)
	@:nativeName("set_axis_x_inverted")
	@:argMeta(0, ":meta"("int32"))
	public function set_axis_x_inverted(@:meta("int32") index:Int, enabled:Bool):Void;
	/**
		Returns [code]true[/code] if the invert flags has the flag for the X-axis in the setting at [param index]. See also [method set_invert_flags].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1116898809)
	@:hash_compatibility(null)
	@:nativeName("is_axis_x_inverted")
	@:argMeta(0, ":meta"("int32"))
	public function is_axis_x_inverted(@:meta("int32") index:Int):Bool;
	/**
		If sets [param enabled] to [code]true[/code], the Y-axis will be inverted.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(300928843)
	@:hash_compatibility(null)
	@:nativeName("set_axis_y_inverted")
	@:argMeta(0, ":meta"("int32"))
	public function set_axis_y_inverted(@:meta("int32") index:Int, enabled:Bool):Void;
	/**
		Returns [code]true[/code] if the invert flags has the flag for the Y-axis in the setting at [param index]. See also [method set_invert_flags].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1116898809)
	@:hash_compatibility(null)
	@:nativeName("is_axis_y_inverted")
	@:argMeta(0, ":meta"("int32"))
	public function is_axis_y_inverted(@:meta("int32") index:Int):Bool;
	/**
		If sets [param enabled] to [code]true[/code], the Z-axis will be inverted.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(300928843)
	@:hash_compatibility(null)
	@:nativeName("set_axis_z_inverted")
	@:argMeta(0, ":meta"("int32"))
	public function set_axis_z_inverted(@:meta("int32") index:Int, enabled:Bool):Void;
	/**
		Returns [code]true[/code] if the invert flags has the flag for the Z-axis in the setting at [param index]. See also [method set_invert_flags].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1116898809)
	@:hash_compatibility(null)
	@:nativeName("is_axis_z_inverted")
	@:argMeta(0, ":meta"("int32"))
	public function is_axis_z_inverted(@:meta("int32") index:Int):Bool;
	/**
		Sets relative option in the setting at [param index] to [param enabled].
		If sets [param enabled] to [code]true[/code], the extracted and applying transform is relative to the rest.
		If sets [param enabled] to [code]false[/code], the extracted transform is absolute.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(300928843)
	@:hash_compatibility(null)
	@:nativeName("set_relative")
	@:argMeta(0, ":meta"("int32"))
	public function set_relative(@:meta("int32") index:Int, enabled:Bool):Void;
	/**
		Returns [code]true[/code] if the relative option is enabled in the setting at [param index].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1116898809)
	@:hash_compatibility(null)
	@:nativeName("is_relative")
	@:argMeta(0, ":meta"("int32"))
	public function is_relative(@:meta("int32") index:Int):Bool;
	/**
		Sets additive option in the setting at [param index] to [param enabled]. This mainly affects the process of applying transform to the [method BoneConstraint3D.set_apply_bone].
		If sets [param enabled] to [code]true[/code], the processed transform is added to the pose of the current apply bone.
		If sets [param enabled] to [code]false[/code], the pose of the current apply bone is replaced with the processed transform. However, if set [method set_relative] to [code]true[/code], the transform is relative to rest.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(300928843)
	@:hash_compatibility(null)
	@:nativeName("set_additive")
	@:argMeta(0, ":meta"("int32"))
	public function set_additive(@:meta("int32") index:Int, enabled:Bool):Void;
	/**
		Returns [code]true[/code] if the additive option is enabled in the setting at [param index].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1116898809)
	@:hash_compatibility(null)
	@:nativeName("is_additive")
	@:argMeta(0, ":meta"("int32"))
	public function is_additive(@:meta("int32") index:Int):Bool;
}