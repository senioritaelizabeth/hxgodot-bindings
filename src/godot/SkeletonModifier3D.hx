/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	[SkeletonModifier3D] retrieves a target [Skeleton3D] by having a [Skeleton3D] parent.
	If there is an [AnimationMixer], a modification always performs after playback process of the [AnimationMixer].
	This node should be used to implement custom IK solvers, constraints, or skeleton physics.
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(false) @:is_instantiable(true) @:api_type("core") @:is_resource(false) @:is_node(true) extern class SkeletonModifier3D extends godot.Node3D {
	public function new();
#if use_properties
	/**
		If [code]true[/code], the [SkeletonModifier3D] will be processing.
	**/
	@:index(null)
	@:getter("is_active")
	@:setter("set_active")
	public var active(get, set) : Bool;
#else

	/**
		If [code]true[/code], the [SkeletonModifier3D] will be processing.
	**/
	@:index(null)
	@:getter("is_active")
	@:setter("set_active")
	public var active : Bool;
#end
#if use_properties
	/**
		Sets the influence of the modification.
		[b]Note:[/b] This value is used by [Skeleton3D] to blend, so the [SkeletonModifier3D] should always apply only 100% of the result without interpolation.
	**/
	@:index(null)
	@:getter("get_influence")
	@:setter("set_influence")
	public var influence(get, set) : Float;
#else

	/**
		Sets the influence of the modification.
		[b]Note:[/b] This value is used by [Skeleton3D] to blend, so the [SkeletonModifier3D] should always apply only 100% of the result without interpolation.
	**/
	@:index(null)
	@:getter("get_influence")
	@:setter("set_influence")
	public var influence : Float;
#end
	/**
		Override this virtual method to implement a custom skeleton modifier. You should do things like get the [Skeleton3D]'s current pose and apply the pose here.
		[method _process_modification_with_delta] must not apply [member influence] to bone poses because the [Skeleton3D] automatically applies influence to all bone poses set by the modifier.
		[param delta] is passed from parent [Skeleton3D]. See also [method Skeleton3D.advance].
		[b]Note:[/b] This method may be called outside [method Node._process] and [method Node._physics_process] with [param delta] is [code]0.0[/code], since the modification should be processed immediately after initialization of the [Skeleton3D].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("_process_modification_with_delta")
	@:argMeta(0, ":meta"("double"))
	public function _process_modification_with_delta(@:meta("double") delta:Float):Void;
	/**
		Override this virtual method to implement a custom skeleton modifier. You should do things like get the [Skeleton3D]'s current pose and apply the pose here.
		[method _process_modification] must not apply [member influence] to bone poses because the [Skeleton3D] automatically applies influence to all bone poses set by the modifier.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("_process_modification")
	public function _process_modification():Void;
	/**
		Called when the skeleton is changed.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(2926744397.)
	@:hash_compatibility(null)
	@:nativeName("_skeleton_changed")
	public function _skeleton_changed(old_skeleton:godot.Skeleton3D, new_skeleton:godot.Skeleton3D):Void;
	/**
		Called when bone names and indices need to be validated, such as when entering the scene tree or changing skeleton.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("_validate_bone_names")
	public function _validate_bone_names():Void;
	/**
		Returns the parent [Skeleton3D] node if it exists. Otherwise, returns [code]null[/code].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1488626673)
	@:hash_compatibility(null)
	@:nativeName("get_skeleton")
	public function get_skeleton():godot.Skeleton3D;
#if use_properties
	public extern inline function set_active(v: Bool): Bool {
		set_active_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_active")
	@:native("set_active")
	public function set_active_impl(active:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_active")
	public function set_active(active:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_active")
	@:native("is_active")
	public function get_active():Bool;
#if use_properties
	public extern inline function set_influence(v: Float): Float {
		set_influence_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_influence")
	@:native("set_influence")
	@:argMeta(0, ":meta"("float"))
	public function set_influence_impl(@:meta("float") influence:Float):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_influence")
	@:argMeta(0, ":meta"("float"))
	public function set_influence(@:meta("float") influence:Float):Void;

#end
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1740695150)
	@:hash_compatibility(null)
	@:nativeName("get_influence")
	public function get_influence():Float;
	/**
		Notifies when the modification have been finished.
		[b]Note:[/b] If you want to get the modified bone pose by the modifier, you must use [method Skeleton3D.get_bone_pose] or [method Skeleton3D.get_bone_global_pose] at the moment this signal is fired.
	**/
	@:signal
	@:nativeName("modification_processed")
	public var modification_processed : godot.Signal;
}