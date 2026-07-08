/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	This node uses hand tracking data from an [XRHandTracker] to pose the skeleton of a hand mesh.
	Positioning of hands is performed by creating an [XRNode3D] ancestor of the hand mesh driven by the same [XRHandTracker].
	The hand tracking position-data is scaled by [member Skeleton3D.motion_scale] when applied to the skeleton, which can be used to adjust the tracked hand to match the scale of the hand model.
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(false) @:is_instantiable(true) @:api_type("core") @:is_resource(false) @:is_node(true) extern class XRHandModifier3D extends godot.SkeletonModifier3D {
	public function new();
#if !use_properties
	/**
		The name of the [XRHandTracker] registered with [XRServer] to obtain the hand tracking data from.
	**/
	@:index(null)
	@:getter("get_hand_tracker")
	@:setter("set_hand_tracker")
	public var hand_tracker : String;
#end
#if !use_properties
	/**
		Specifies the type of updates to perform on the bones.
	**/
	@:index(null)
	@:getter("get_bone_update")
	@:setter("set_bone_update")
	public var bone_update : Int;
#end
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3304788590.)
	@:hash_compatibility(null)
	@:nativeName("set_hand_tracker")
	public function set_hand_tracker(tracker_name:godot.StringName):Void;
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2002593661)
	@:hash_compatibility(null)
	@:nativeName("get_hand_tracker")
	public function get_hand_tracker():godot.StringName;
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3635701455.)
	@:hash_compatibility(null)
	@:nativeName("set_bone_update")
	public function set_bone_update(bone_update:godot.XRHandModifier3D_BoneUpdate):Void;
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2873665691.)
	@:hash_compatibility(null)
	@:nativeName("get_bone_update")
	public function get_bone_update():godot.XRHandModifier3D_BoneUpdate;
}