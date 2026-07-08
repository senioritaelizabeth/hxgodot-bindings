/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	Apply the copied transform of the bone set by [method BoneConstraint3D.set_reference_bone] to the bone set by [method BoneConstraint3D.set_apply_bone] about the specific axis with remapping it with some options.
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
	[b]Note:[/b] If there is a rotation greater than [code]180[/code] degrees with constrained axes, flipping may occur.
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(false) @:is_instantiable(true) @:api_type("core") @:is_resource(false) @:is_node(true) extern class ConvertTransformModifier3D extends godot.BoneConstraint3D {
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
		Sets the operation of the remapping destination transform.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1386463405)
	@:hash_compatibility(null)
	@:nativeName("set_apply_transform_mode")
	@:argMeta(0, ":meta"("int32"))
	public function set_apply_transform_mode(@:meta("int32") index:Int, transform_mode:godot.ConvertTransformModifier3D_TransformMode):Void;
	/**
		Returns the operation of the remapping destination transform.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3234663511.)
	@:hash_compatibility(null)
	@:nativeName("get_apply_transform_mode")
	@:argMeta(0, ":meta"("int32"))
	public function get_apply_transform_mode(@:meta("int32") index:Int):godot.ConvertTransformModifier3D_TransformMode;
	/**
		Sets the axis of the remapping destination transform.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(776736805)
	@:hash_compatibility(null)
	@:nativeName("set_apply_axis")
	@:argMeta(0, ":meta"("int32"))
	public function set_apply_axis(@:meta("int32") index:Int, axis:godot.Vector3_Axis):Void;
	/**
		Returns the axis of the remapping destination transform.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4131134770.)
	@:hash_compatibility(null)
	@:nativeName("get_apply_axis")
	@:argMeta(0, ":meta"("int32"))
	public function get_apply_axis(@:meta("int32") index:Int):godot.Vector3_Axis;
	/**
		Sets the minimum value of the remapping destination range.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1602489585)
	@:hash_compatibility(null)
	@:nativeName("set_apply_range_min")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("float"))
	public function set_apply_range_min(@:meta("int32") index:Int, @:meta("float") range_min:Float):Void;
	/**
		Returns the minimum value of the remapping destination range.
	**/
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2339986948.)
	@:hash_compatibility(null)
	@:nativeName("get_apply_range_min")
	@:argMeta(0, ":meta"("int32"))
	public function get_apply_range_min(@:meta("int32") index:Int):Float;
	/**
		Sets the maximum value of the remapping destination range.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1602489585)
	@:hash_compatibility(null)
	@:nativeName("set_apply_range_max")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("float"))
	public function set_apply_range_max(@:meta("int32") index:Int, @:meta("float") range_max:Float):Void;
	/**
		Returns the maximum value of the remapping destination range.
	**/
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2339986948.)
	@:hash_compatibility(null)
	@:nativeName("get_apply_range_max")
	@:argMeta(0, ":meta"("int32"))
	public function get_apply_range_max(@:meta("int32") index:Int):Float;
	/**
		Sets the operation of the remapping source transform.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1386463405)
	@:hash_compatibility(null)
	@:nativeName("set_reference_transform_mode")
	@:argMeta(0, ":meta"("int32"))
	public function set_reference_transform_mode(@:meta("int32") index:Int, transform_mode:godot.ConvertTransformModifier3D_TransformMode):Void;
	/**
		Returns the operation of the remapping source transform.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3234663511.)
	@:hash_compatibility(null)
	@:nativeName("get_reference_transform_mode")
	@:argMeta(0, ":meta"("int32"))
	public function get_reference_transform_mode(@:meta("int32") index:Int):godot.ConvertTransformModifier3D_TransformMode;
	/**
		Sets the axis of the remapping source transform.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(776736805)
	@:hash_compatibility(null)
	@:nativeName("set_reference_axis")
	@:argMeta(0, ":meta"("int32"))
	public function set_reference_axis(@:meta("int32") index:Int, axis:godot.Vector3_Axis):Void;
	/**
		Returns the axis of the remapping source transform.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4131134770.)
	@:hash_compatibility(null)
	@:nativeName("get_reference_axis")
	@:argMeta(0, ":meta"("int32"))
	public function get_reference_axis(@:meta("int32") index:Int):godot.Vector3_Axis;
	/**
		Sets the minimum value of the remapping source range.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1602489585)
	@:hash_compatibility(null)
	@:nativeName("set_reference_range_min")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("float"))
	public function set_reference_range_min(@:meta("int32") index:Int, @:meta("float") range_min:Float):Void;
	/**
		Returns the minimum value of the remapping source range.
	**/
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2339986948.)
	@:hash_compatibility(null)
	@:nativeName("get_reference_range_min")
	@:argMeta(0, ":meta"("int32"))
	public function get_reference_range_min(@:meta("int32") index:Int):Float;
	/**
		Sets the maximum value of the remapping source range.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1602489585)
	@:hash_compatibility(null)
	@:nativeName("set_reference_range_max")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("float"))
	public function set_reference_range_max(@:meta("int32") index:Int, @:meta("float") range_max:Float):Void;
	/**
		Returns the maximum value of the remapping source range.
	**/
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2339986948.)
	@:hash_compatibility(null)
	@:nativeName("get_reference_range_max")
	@:argMeta(0, ":meta"("int32"))
	public function get_reference_range_max(@:meta("int32") index:Int):Float;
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