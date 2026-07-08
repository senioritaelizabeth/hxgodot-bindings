/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	The [Node3D] node is the base representation of a node in 3D space. All other 3D nodes inherit from this class.
	Affine operations (translation, rotation, scale) are calculated in the coordinate system relative to the parent, unless the [Node3D]'s [member top_level] is [code]true[/code]. In this coordinate system, affine operations correspond to direct affine operations on the [Node3D]'s [member transform]. The term [i]parent space[/i] refers to this coordinate system. The coordinate system that is attached to the [Node3D] itself is referred to as object-local coordinate system, or [i]local space[/i].
	[b]Note:[/b] Unless otherwise specified, all methods that need angle parameters must receive angles in [i]radians[/i]. To convert degrees to radians, use [method @GlobalScope.deg_to_rad].
	[b]Note:[/b] In Godot 3 and older, [Node3D] was named [i]Spatial[/i].
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(false) @:is_instantiable(true) @:api_type("core") @:is_resource(false) @:is_node(true) extern class Node3D extends godot.Node {
	public function new();
	/**
		Notification received when this node's [member global_transform] changes, if [method is_transform_notification_enabled] is [code]true[/code]. See also [method set_notify_transform].
		[b]Note:[/b] Most 3D nodes such as [VisualInstance3D] or [CollisionObject3D] automatically enable this to function correctly.
		[b]Note:[/b] In the editor, nodes will propagate this notification to their children if a gizmo is attached (see [method add_gizmo]).
	**/
	public static var NOTIFICATION_TRANSFORM_CHANGED : Int;
	/**
		Notification received when this node is registered to a new [World3D] (see [method get_world_3d]).
	**/
	public static var NOTIFICATION_ENTER_WORLD : Int;
	/**
		Notification received when this node is unregistered from the current [World3D] (see [method get_world_3d]).
		This notification is sent in reversed order.
	**/
	public static var NOTIFICATION_EXIT_WORLD : Int;
	/**
		Notification received when this node's visibility changes (see [member visible] and [method is_visible_in_tree]).
		This notification is received [i]before[/i] the related [signal visibility_changed] signal.
	**/
	public static var NOTIFICATION_VISIBILITY_CHANGED : Int;
	/**
		Notification received when this node's [member transform] changes, if [method is_local_transform_notification_enabled] is [code]true[/code]. This is not received when a parent [Node3D]'s [member transform] changes. See also [method set_notify_local_transform].
		[b]Note:[/b] Some 3D nodes such as [CSGShape3D] or [CollisionShape3D] automatically enable this to function correctly.
	**/
	public static var NOTIFICATION_LOCAL_TRANSFORM_CHANGED : Int;
#if use_properties
	/**
		The local transformation of this node, in parent space (relative to the parent node). Contains and represents this node's [member position], [member rotation], and [member scale].
	**/
	@:index(null)
	@:getter("get_transform")
	@:setter("set_transform")
	@:reassignOnSubfieldEdit(set_transform_impl, basis, origin)
	public var transform(get, set) : godot.Transform3D;
#else

	/**
		The local transformation of this node, in parent space (relative to the parent node). Contains and represents this node's [member position], [member rotation], and [member scale].
	**/
	@:index(null)
	@:getter("get_transform")
	@:setter("set_transform")
	public var transform : godot.Transform3D;
#end
#if use_properties
	/**
		The transformation of this node, in global space (relative to the world). Contains and represents this node's [member global_position], [member global_rotation], and global scale.
		[b]Note:[/b] If the node is not inside the tree, getting this property fails and returns [constant Transform3D.IDENTITY].
	**/
	@:index(null)
	@:getter("get_global_transform")
	@:setter("set_global_transform")
	@:reassignOnSubfieldEdit(set_global_transform_impl, basis, origin)
	public var global_transform(get, set) : godot.Transform3D;
#else

	/**
		The transformation of this node, in global space (relative to the world). Contains and represents this node's [member global_position], [member global_rotation], and global scale.
		[b]Note:[/b] If the node is not inside the tree, getting this property fails and returns [constant Transform3D.IDENTITY].
	**/
	@:index(null)
	@:getter("get_global_transform")
	@:setter("set_global_transform")
	public var global_transform : godot.Transform3D;
#end
#if use_properties
	/**
		Position (translation) of this node in parent space (relative to the parent node). This is equivalent to the [member transform]'s [member Transform3D.origin].
	**/
	@:index(null)
	@:getter("get_position")
	@:setter("set_position")
	@:reassignOnSubfieldEdit(set_position_impl, x, y, z)
	public var position(get, set) : godot.Vector3;
#else

	/**
		Position (translation) of this node in parent space (relative to the parent node). This is equivalent to the [member transform]'s [member Transform3D.origin].
	**/
	@:index(null)
	@:getter("get_position")
	@:setter("set_position")
	public var position : godot.Vector3;
#end
#if use_properties
	/**
		Rotation of this node as [url=https://en.wikipedia.org/wiki/Euler_angles]Euler angles[/url], in radians and in parent space (relative to the parent node). This value is obtained from [member basis]'s rotation.
		- The [member Vector3.x] is the angle around the local X axis (pitch);
		- The [member Vector3.y] is the angle around the local Y axis (yaw);
		- The [member Vector3.z] is the angle around the local Z axis (roll).
		The order of each consecutive rotation can be changed with [member rotation_order] (see [enum EulerOrder] constants). In Godot, Euler angles always use intrinsic order. By default, the intrinsic YXZ convention is used ([constant EULER_ORDER_YXZ]).
		[b]Note:[/b] This property is edited in degrees in the inspector. If you want to use degrees in a script, use [member rotation_degrees].
	**/
	@:index(null)
	@:getter("get_rotation")
	@:setter("set_rotation")
	@:reassignOnSubfieldEdit(set_rotation_impl, x, y, z)
	public var rotation(get, set) : godot.Vector3;
#else

	/**
		Rotation of this node as [url=https://en.wikipedia.org/wiki/Euler_angles]Euler angles[/url], in radians and in parent space (relative to the parent node). This value is obtained from [member basis]'s rotation.
		- The [member Vector3.x] is the angle around the local X axis (pitch);
		- The [member Vector3.y] is the angle around the local Y axis (yaw);
		- The [member Vector3.z] is the angle around the local Z axis (roll).
		The order of each consecutive rotation can be changed with [member rotation_order] (see [enum EulerOrder] constants). In Godot, Euler angles always use intrinsic order. By default, the intrinsic YXZ convention is used ([constant EULER_ORDER_YXZ]).
		[b]Note:[/b] This property is edited in degrees in the inspector. If you want to use degrees in a script, use [member rotation_degrees].
	**/
	@:index(null)
	@:getter("get_rotation")
	@:setter("set_rotation")
	public var rotation : godot.Vector3;
#end
#if use_properties
	/**
		The [member rotation] of this node, in degrees instead of radians.
		[b]Note:[/b] This is [b]not[/b] the property available in the Inspector dock.
	**/
	@:index(null)
	@:getter("get_rotation_degrees")
	@:setter("set_rotation_degrees")
	@:reassignOnSubfieldEdit(set_rotation_degrees_impl, x, y, z)
	public var rotation_degrees(get, set) : godot.Vector3;
#else

	/**
		The [member rotation] of this node, in degrees instead of radians.
		[b]Note:[/b] This is [b]not[/b] the property available in the Inspector dock.
	**/
	@:index(null)
	@:getter("get_rotation_degrees")
	@:setter("set_rotation_degrees")
	public var rotation_degrees : godot.Vector3;
#end
#if use_properties
	/**
		Rotation of this node represented as a [Quaternion] in parent space (relative to the parent node). This value is obtained from [member basis]'s rotation.
		[b]Note:[/b] Quaternions are much more suitable for 3D math but are less intuitive. Setting this property can be useful for interpolation (see [method Quaternion.slerp]).
	**/
	@:index(null)
	@:getter("get_quaternion")
	@:setter("set_quaternion")
	@:reassignOnSubfieldEdit(set_quaternion_impl, x, y, z, w)
	public var quaternion(get, set) : godot.Quaternion;
#else

	/**
		Rotation of this node represented as a [Quaternion] in parent space (relative to the parent node). This value is obtained from [member basis]'s rotation.
		[b]Note:[/b] Quaternions are much more suitable for 3D math but are less intuitive. Setting this property can be useful for interpolation (see [method Quaternion.slerp]).
	**/
	@:index(null)
	@:getter("get_quaternion")
	@:setter("set_quaternion")
	public var quaternion : godot.Quaternion;
#end
#if use_properties
	/**
		Basis of the [member transform] property. Represents the rotation, scale, and shear of this node in parent space (relative to the parent node).
	**/
	@:index(null)
	@:getter("get_basis")
	@:setter("set_basis")
	@:reassignOnSubfieldEdit(set_basis_impl)
	public var basis(get, set) : godot.Basis;
#else

	/**
		Basis of the [member transform] property. Represents the rotation, scale, and shear of this node in parent space (relative to the parent node).
	**/
	@:index(null)
	@:getter("get_basis")
	@:setter("set_basis")
	public var basis : godot.Basis;
#end
#if use_properties
	/**
		Scale of this node in local space (relative to this node). This value is obtained from [member basis]'s scale.
		[b]Note:[/b] The behavior of some 3D node types is not affected by this property. These include [Light3D], [Camera3D], [AudioStreamPlayer3D], and more.
		[b]Warning:[/b] The scale's components must either be all positive or all negative, and [b]not[/b] exactly [code]0.0[/code]. Otherwise, it won't be possible to obtain the scale from the [member basis]. This may cause the intended scale to be lost when reloaded from disk, and potentially other unstable behavior.
	**/
	@:index(null)
	@:getter("get_scale")
	@:setter("set_scale")
	@:reassignOnSubfieldEdit(set_scale_impl, x, y, z)
	public var scale(get, set) : godot.Vector3;
#else

	/**
		Scale of this node in local space (relative to this node). This value is obtained from [member basis]'s scale.
		[b]Note:[/b] The behavior of some 3D node types is not affected by this property. These include [Light3D], [Camera3D], [AudioStreamPlayer3D], and more.
		[b]Warning:[/b] The scale's components must either be all positive or all negative, and [b]not[/b] exactly [code]0.0[/code]. Otherwise, it won't be possible to obtain the scale from the [member basis]. This may cause the intended scale to be lost when reloaded from disk, and potentially other unstable behavior.
	**/
	@:index(null)
	@:getter("get_scale")
	@:setter("set_scale")
	public var scale : godot.Vector3;
#end
#if !use_properties
	/**
		How this node's rotation and scale are displayed in the Inspector dock.
	**/
	@:index(null)
	@:getter("get_rotation_edit_mode")
	@:setter("set_rotation_edit_mode")
	public var rotation_edit_mode : Int;
#end
#if !use_properties
	/**
		The axis rotation order of the [member rotation] property. In Godot, Euler angles always use intrinsic order, meaning that the final orientation is calculated by rotating around the local axes in this order.
	**/
	@:index(null)
	@:getter("get_rotation_order")
	@:setter("set_rotation_order")
	public var rotation_order : Int;
#end
#if use_properties
	/**
		If [code]true[/code], the node does not inherit its transformations from its parent. As such, node transformations will only be in global space, which also means that [member global_transform] and [member transform] will be identical.
	**/
	@:index(null)
	@:getter("is_set_as_top_level")
	@:setter("set_as_top_level")
	public var top_level(get, set) : Bool;
#else

	/**
		If [code]true[/code], the node does not inherit its transformations from its parent. As such, node transformations will only be in global space, which also means that [member global_transform] and [member transform] will be identical.
	**/
	@:index(null)
	@:getter("is_set_as_top_level")
	@:setter("set_as_top_level")
	public var top_level : Bool;
#end
#if use_properties
	/**
		Global position (translation) of this node in global space (relative to the world). This is equivalent to the [member global_transform]'s [member Transform3D.origin].
		[b]Note:[/b] If the node is not inside the tree, getting this property fails and returns [constant Vector3.ZERO].
	**/
	@:index(null)
	@:getter("get_global_position")
	@:setter("set_global_position")
	@:reassignOnSubfieldEdit(set_global_position_impl, x, y, z)
	public var global_position(get, set) : godot.Vector3;
#else

	/**
		Global position (translation) of this node in global space (relative to the world). This is equivalent to the [member global_transform]'s [member Transform3D.origin].
		[b]Note:[/b] If the node is not inside the tree, getting this property fails and returns [constant Vector3.ZERO].
	**/
	@:index(null)
	@:getter("get_global_position")
	@:setter("set_global_position")
	public var global_position : godot.Vector3;
#end
#if use_properties
	/**
		Basis of the [member global_transform] property. Represents the rotation, scale, and shear of this node in global space (relative to the world).
		[b]Note:[/b] If the node is not inside the tree, getting this property fails and returns [constant Basis.IDENTITY].
	**/
	@:index(null)
	@:getter("get_global_basis")
	@:setter("set_global_basis")
	@:reassignOnSubfieldEdit(set_global_basis_impl)
	public var global_basis(get, set) : godot.Basis;
#else

	/**
		Basis of the [member global_transform] property. Represents the rotation, scale, and shear of this node in global space (relative to the world).
		[b]Note:[/b] If the node is not inside the tree, getting this property fails and returns [constant Basis.IDENTITY].
	**/
	@:index(null)
	@:getter("get_global_basis")
	@:setter("set_global_basis")
	public var global_basis : godot.Basis;
#end
#if use_properties
	/**
		Global rotation of this node as [url=https://en.wikipedia.org/wiki/Euler_angles]Euler angles[/url], in radians and in global space (relative to the world). This value is obtained from [member global_basis]'s rotation.
		- The [member Vector3.x] is the angle around the global X axis (pitch);
		- The [member Vector3.y] is the angle around the global Y axis (yaw);
		- The [member Vector3.z] is the angle around the global Z axis (roll).
		[b]Note:[/b] Unlike [member rotation], this property always follows the YXZ convention ([constant EULER_ORDER_YXZ]).
		[b]Note:[/b] If the node is not inside the tree, getting this property fails and returns [constant Vector3.ZERO].
	**/
	@:index(null)
	@:getter("get_global_rotation")
	@:setter("set_global_rotation")
	@:reassignOnSubfieldEdit(set_global_rotation_impl, x, y, z)
	public var global_rotation(get, set) : godot.Vector3;
#else

	/**
		Global rotation of this node as [url=https://en.wikipedia.org/wiki/Euler_angles]Euler angles[/url], in radians and in global space (relative to the world). This value is obtained from [member global_basis]'s rotation.
		- The [member Vector3.x] is the angle around the global X axis (pitch);
		- The [member Vector3.y] is the angle around the global Y axis (yaw);
		- The [member Vector3.z] is the angle around the global Z axis (roll).
		[b]Note:[/b] Unlike [member rotation], this property always follows the YXZ convention ([constant EULER_ORDER_YXZ]).
		[b]Note:[/b] If the node is not inside the tree, getting this property fails and returns [constant Vector3.ZERO].
	**/
	@:index(null)
	@:getter("get_global_rotation")
	@:setter("set_global_rotation")
	public var global_rotation : godot.Vector3;
#end
#if use_properties
	/**
		The [member global_rotation] of this node, in degrees instead of radians.
		[b]Note:[/b] If the node is not inside the tree, getting this property fails and returns [constant Vector3.ZERO].
	**/
	@:index(null)
	@:getter("get_global_rotation_degrees")
	@:setter("set_global_rotation_degrees")
	@:reassignOnSubfieldEdit(set_global_rotation_degrees_impl, x, y, z)
	public var global_rotation_degrees(get, set) : godot.Vector3;
#else

	/**
		The [member global_rotation] of this node, in degrees instead of radians.
		[b]Note:[/b] If the node is not inside the tree, getting this property fails and returns [constant Vector3.ZERO].
	**/
	@:index(null)
	@:getter("get_global_rotation_degrees")
	@:setter("set_global_rotation_degrees")
	public var global_rotation_degrees : godot.Vector3;
#end
#if use_properties
	/**
		If [code]true[/code], this node can be visible. The node is only rendered when all of its ancestors are visible, as well. That means [method is_visible_in_tree] must return [code]true[/code].
	**/
	@:index(null)
	@:getter("is_visible")
	@:setter("set_visible")
	public var visible(get, set) : Bool;
#else

	/**
		If [code]true[/code], this node can be visible. The node is only rendered when all of its ancestors are visible, as well. That means [method is_visible_in_tree] must return [code]true[/code].
	**/
	@:index(null)
	@:getter("is_visible")
	@:setter("set_visible")
	public var visible : Bool;
#end
#if use_properties
	/**
		Path to the visibility range parent for this node and its descendants. The visibility parent must be a [GeometryInstance3D].
		Any visual instance will only be visible if the visibility parent (and all of its visibility ancestors) is hidden by being closer to the camera than its own [member GeometryInstance3D.visibility_range_begin]. Nodes hidden via the [member Node3D.visible] property are essentially removed from the visibility dependency tree, so dependent instances will not take the hidden node or its descendants into account.
	**/
	@:index(null)
	@:getter("get_visibility_parent")
	@:setter("set_visibility_parent")
	@:reassignOnSubfieldEdit(set_visibility_parent_impl)
	public var visibility_parent(get, set) : godot.NodePath;
#else

	/**
		Path to the visibility range parent for this node and its descendants. The visibility parent must be a [GeometryInstance3D].
		Any visual instance will only be visible if the visibility parent (and all of its visibility ancestors) is hidden by being closer to the camera than its own [member GeometryInstance3D.visibility_range_begin]. Nodes hidden via the [member Node3D.visible] property are essentially removed from the visibility dependency tree, so dependent instances will not take the hidden node or its descendants into account.
	**/
	@:index(null)
	@:getter("get_visibility_parent")
	@:setter("set_visibility_parent")
	public var visibility_parent : godot.NodePath;
#end
#if use_properties
	public extern inline function set_transform(v: godot.Transform3D): godot.Transform3D {
		set_transform_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2952846383.)
	@:hash_compatibility(null)
	@:nativeName("set_transform")
	@:native("set_transform")
	public function set_transform_impl(local:godot.Transform3D):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2952846383.)
	@:hash_compatibility(null)
	@:nativeName("set_transform")
	public function set_transform(local:godot.Transform3D):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3229777777.)
	@:hash_compatibility(null)
	@:nativeName("get_transform")
	public function get_transform():godot.Transform3D;
#if use_properties
	public extern inline function set_position(v: godot.Vector3): godot.Vector3 {
		set_position_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3460891852.)
	@:hash_compatibility(null)
	@:nativeName("set_position")
	@:native("set_position")
	public function set_position_impl(position:godot.Vector3):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3460891852.)
	@:hash_compatibility(null)
	@:nativeName("set_position")
	public function set_position(position:godot.Vector3):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3360562783.)
	@:hash_compatibility(null)
	@:nativeName("get_position")
	public function get_position():godot.Vector3;
#if use_properties
	public extern inline function set_rotation(v: godot.Vector3): godot.Vector3 {
		set_rotation_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3460891852.)
	@:hash_compatibility(null)
	@:nativeName("set_rotation")
	@:native("set_rotation")
	public function set_rotation_impl(euler_radians:godot.Vector3):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3460891852.)
	@:hash_compatibility(null)
	@:nativeName("set_rotation")
	public function set_rotation(euler_radians:godot.Vector3):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3360562783.)
	@:hash_compatibility(null)
	@:nativeName("get_rotation")
	public function get_rotation():godot.Vector3;
#if use_properties
	public extern inline function set_rotation_degrees(v: godot.Vector3): godot.Vector3 {
		set_rotation_degrees_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3460891852.)
	@:hash_compatibility(null)
	@:nativeName("set_rotation_degrees")
	@:native("set_rotation_degrees")
	public function set_rotation_degrees_impl(euler_degrees:godot.Vector3):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3460891852.)
	@:hash_compatibility(null)
	@:nativeName("set_rotation_degrees")
	public function set_rotation_degrees(euler_degrees:godot.Vector3):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3360562783.)
	@:hash_compatibility(null)
	@:nativeName("get_rotation_degrees")
	public function get_rotation_degrees():godot.Vector3;
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1820889989)
	@:hash_compatibility(null)
	@:nativeName("set_rotation_order")
	public function set_rotation_order(order:godot.EulerOrder):Void;
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(916939469)
	@:hash_compatibility(null)
	@:nativeName("get_rotation_order")
	public function get_rotation_order():godot.EulerOrder;
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(141483330)
	@:hash_compatibility(null)
	@:nativeName("set_rotation_edit_mode")
	public function set_rotation_edit_mode(edit_mode:godot.Node3D_RotationEditMode):Void;
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1572188370)
	@:hash_compatibility(null)
	@:nativeName("get_rotation_edit_mode")
	public function get_rotation_edit_mode():godot.Node3D_RotationEditMode;
#if use_properties
	public extern inline function set_scale(v: godot.Vector3): godot.Vector3 {
		set_scale_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3460891852.)
	@:hash_compatibility(null)
	@:nativeName("set_scale")
	@:native("set_scale")
	public function set_scale_impl(scale:godot.Vector3):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3460891852.)
	@:hash_compatibility(null)
	@:nativeName("set_scale")
	public function set_scale(scale:godot.Vector3):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3360562783.)
	@:hash_compatibility(null)
	@:nativeName("get_scale")
	public function get_scale():godot.Vector3;
#if use_properties
	public extern inline function set_quaternion(v: godot.Quaternion): godot.Quaternion {
		set_quaternion_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1727505552)
	@:hash_compatibility(null)
	@:nativeName("set_quaternion")
	@:native("set_quaternion")
	public function set_quaternion_impl(quaternion:godot.Quaternion):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1727505552)
	@:hash_compatibility(null)
	@:nativeName("set_quaternion")
	public function set_quaternion(quaternion:godot.Quaternion):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1222331677)
	@:hash_compatibility(null)
	@:nativeName("get_quaternion")
	public function get_quaternion():godot.Quaternion;
#if use_properties
	public extern inline function set_basis(v: godot.Basis): godot.Basis {
		set_basis_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1055510324)
	@:hash_compatibility(null)
	@:nativeName("set_basis")
	@:native("set_basis")
	public function set_basis_impl(basis:godot.Basis):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1055510324)
	@:hash_compatibility(null)
	@:nativeName("set_basis")
	public function set_basis(basis:godot.Basis):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2716978435.)
	@:hash_compatibility(null)
	@:nativeName("get_basis")
	public function get_basis():godot.Basis;
#if use_properties
	public extern inline function set_global_transform(v: godot.Transform3D): godot.Transform3D {
		set_global_transform_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2952846383.)
	@:hash_compatibility(null)
	@:nativeName("set_global_transform")
	@:native("set_global_transform")
	public function set_global_transform_impl(global:godot.Transform3D):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2952846383.)
	@:hash_compatibility(null)
	@:nativeName("set_global_transform")
	public function set_global_transform(global:godot.Transform3D):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3229777777.)
	@:hash_compatibility(null)
	@:nativeName("get_global_transform")
	public function get_global_transform():godot.Transform3D;
	/**
		When using physics interpolation, there will be circumstances in which you want to know the interpolated (displayed) transform of a node rather than the standard transform (which may only be accurate to the most recent physics tick).
		This is particularly important for frame-based operations that take place in [method Node._process], rather than [method Node._physics_process]. Examples include [Camera3D]s focusing on a node, or finding where to fire lasers from on a frame rather than physics tick.
		[b]Note:[/b] This function creates an interpolation pump on the [Node3D] the first time it is called, which can respond to physics interpolation resets. If you get problems with "streaking" when initially following a [Node3D], be sure to call [method get_global_transform_interpolated] at least once [i]before[/i] resetting the [Node3D] physics interpolation.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4183770049.)
	@:hash_compatibility(null)
	@:nativeName("get_global_transform_interpolated")
	public function get_global_transform_interpolated():godot.Transform3D;
#if use_properties
	public extern inline function set_global_position(v: godot.Vector3): godot.Vector3 {
		set_global_position_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3460891852.)
	@:hash_compatibility(null)
	@:nativeName("set_global_position")
	@:native("set_global_position")
	public function set_global_position_impl(position:godot.Vector3):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3460891852.)
	@:hash_compatibility(null)
	@:nativeName("set_global_position")
	public function set_global_position(position:godot.Vector3):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3360562783.)
	@:hash_compatibility(null)
	@:nativeName("get_global_position")
	public function get_global_position():godot.Vector3;
#if use_properties
	public extern inline function set_global_basis(v: godot.Basis): godot.Basis {
		set_global_basis_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1055510324)
	@:hash_compatibility(null)
	@:nativeName("set_global_basis")
	@:native("set_global_basis")
	public function set_global_basis_impl(basis:godot.Basis):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1055510324)
	@:hash_compatibility(null)
	@:nativeName("set_global_basis")
	public function set_global_basis(basis:godot.Basis):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2716978435.)
	@:hash_compatibility(null)
	@:nativeName("get_global_basis")
	public function get_global_basis():godot.Basis;
#if use_properties
	public extern inline function set_global_rotation(v: godot.Vector3): godot.Vector3 {
		set_global_rotation_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3460891852.)
	@:hash_compatibility(null)
	@:nativeName("set_global_rotation")
	@:native("set_global_rotation")
	public function set_global_rotation_impl(euler_radians:godot.Vector3):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3460891852.)
	@:hash_compatibility(null)
	@:nativeName("set_global_rotation")
	public function set_global_rotation(euler_radians:godot.Vector3):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3360562783.)
	@:hash_compatibility(null)
	@:nativeName("get_global_rotation")
	public function get_global_rotation():godot.Vector3;
#if use_properties
	public extern inline function set_global_rotation_degrees(v: godot.Vector3): godot.Vector3 {
		set_global_rotation_degrees_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3460891852.)
	@:hash_compatibility(null)
	@:nativeName("set_global_rotation_degrees")
	@:native("set_global_rotation_degrees")
	public function set_global_rotation_degrees_impl(euler_degrees:godot.Vector3):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3460891852.)
	@:hash_compatibility(null)
	@:nativeName("set_global_rotation_degrees")
	public function set_global_rotation_degrees(euler_degrees:godot.Vector3):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3360562783.)
	@:hash_compatibility(null)
	@:nativeName("get_global_rotation_degrees")
	public function get_global_rotation_degrees():godot.Vector3;
	/**
		Returns the parent [Node3D] that directly affects this node's [member global_transform]. Returns [code]null[/code] if no parent exists, the parent is not a [Node3D], or [member top_level] is [code]true[/code].
		[b]Note:[/b] This method is not always equivalent to [method Node.get_parent], which does not take [member top_level] into account.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(151077316)
	@:hash_compatibility(null)
	@:nativeName("get_parent_node_3d")
	public function get_parent_node_3d():godot.Node3D;
	/**
		If [code]true[/code], the node will not receive [constant NOTIFICATION_TRANSFORM_CHANGED] or [constant NOTIFICATION_LOCAL_TRANSFORM_CHANGED].
		It may useful to call this method when handling these notifications to prevent infinite recursion.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_ignore_transform_notification")
	public function set_ignore_transform_notification(enabled:Bool):Void;
#if use_properties
	public extern inline function set_top_level(v: Bool): Bool {
		set_top_level_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_as_top_level")
	@:native("set_top_level")
	public function set_top_level_impl(enable:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_as_top_level")
	@:native("set_as_top_level")
	public function set_top_level(enable:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_set_as_top_level")
	@:native("is_set_as_top_level")
	public function get_top_level():Bool;
	/**
		If [code]true[/code], this node's [member global_transform] is automatically orthonormalized. This results in this node not appearing distorted, as if its global scale were set to [constant Vector3.ONE] (or its negative counterpart). See also [method is_scale_disabled] and [method orthonormalize].
		[b]Note:[/b] [member transform] is not affected by this setting.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_disable_scale")
	public function set_disable_scale(disable:Bool):Void;
	/**
		Returns [code]true[/code] if this node's [member global_transform] is automatically orthonormalized. This results in this node not appearing distorted, as if its global scale were set to [constant Vector3.ONE] (or its negative counterpart). See also [method set_disable_scale] and [method orthonormalize].
		[b]Note:[/b] [member transform] is not affected by this setting.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_scale_disabled")
	public function is_scale_disabled():Bool;
	/**
		Returns the [World3D] this node is registered to.
		Usually, this is the same as the world used by this node's viewport (see [method Node.get_viewport] and [method Viewport.find_world_3d]).
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(317588385)
	@:hash_compatibility(null)
	@:nativeName("get_world_3d")
	public function get_world_3d():godot.World3D;
	/**
		Forces the node's [member global_transform] to update, by sending [constant NOTIFICATION_TRANSFORM_CHANGED]. Fails if the node is not inside the tree.
		[b]Note:[/b] For performance reasons, transform changes are usually accumulated and applied [i]once[/i] at the end of the frame. The update propagates through [Node3D] children, as well. Therefore, use this method only when you need an up-to-date transform (such as during physics operations).
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("force_update_transform")
	public function force_update_transform():Void;
#if use_properties
	public extern inline function set_visibility_parent(v: godot.NodePath): godot.NodePath {
		set_visibility_parent_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1348162250)
	@:hash_compatibility(null)
	@:nativeName("set_visibility_parent")
	@:native("set_visibility_parent")
	public function set_visibility_parent_impl(path:godot.NodePath):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1348162250)
	@:hash_compatibility(null)
	@:nativeName("set_visibility_parent")
	public function set_visibility_parent(path:godot.NodePath):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4075236667.)
	@:hash_compatibility(null)
	@:nativeName("get_visibility_parent")
	public function get_visibility_parent():godot.NodePath;
	/**
		Updates all the [EditorNode3DGizmo] objects attached to this node. Only works in the editor.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("update_gizmos")
	public function update_gizmos():Void;
	/**
		Attaches the given [param gizmo] to this node. Only works in the editor.
		[b]Note:[/b] [param gizmo] should be an [EditorNode3DGizmo]. The argument type is [Node3DGizmo] to avoid depending on editor classes in [Node3D].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1544533845)
	@:hash_compatibility(null)
	@:nativeName("add_gizmo")
	public function add_gizmo(gizmo:godot.Node3DGizmo):Void;
	/**
		Returns all the [EditorNode3DGizmo] objects attached to this node. Only works in the editor.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3995934104.)
	@:hash_compatibility(null)
	@:nativeName("get_gizmos")
	public function get_gizmos():Array<godot.Node3DGizmo>;
	/**
		Clears all [EditorNode3DGizmo] objects attached to this node. Only works in the editor.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("clear_gizmos")
	public function clear_gizmos():Void;
	/**
		Selects the [param gizmo]'s subgizmo with the given [param id] and sets its transform. Only works in the editor.
		[b]Note:[/b] The gizmo object would typically be an instance of [EditorNode3DGizmo], but the argument type is kept generic to avoid creating a dependency on editor classes in [Node3D].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3317607635.)
	@:hash_compatibility(null)
	@:nativeName("set_subgizmo_selection")
	@:argMeta(1, ":meta"("int32"))
	public function set_subgizmo_selection(gizmo:godot.Node3DGizmo, @:meta("int32") id:Int, transform:godot.Transform3D):Void;
	/**
		Deselects all subgizmos for this node. Useful to call when the selected subgizmo may no longer exist after a property change. Only works in the editor.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("clear_subgizmo_selection")
	public function clear_subgizmo_selection():Void;
#if use_properties
	public extern inline function set_visible(v: Bool): Bool {
		set_visible_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_visible")
	@:native("set_visible")
	public function set_visible_impl(visible:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_visible")
	public function set_visible(visible:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_visible")
	@:native("is_visible")
	public function get_visible():Bool;
	/**
		Returns [code]true[/code] if this node is inside the scene tree and the [member visible] property is [code]true[/code] for this node and all of its [Node3D] ancestors [i]in sequence[/i]. An ancestor of any other type (such as [Node] or [Node2D]) breaks the sequence. See also [method Node.get_parent].
		[b]Note:[/b] This method cannot take [member VisualInstance3D.layers] into account, so even if this method returns [code]true[/code], the node may not be rendered.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_visible_in_tree")
	public function is_visible_in_tree():Bool;
	/**
		Allows this node to be rendered. Equivalent to setting [member visible] to [code]true[/code]. This is the opposite of [method hide].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("show")
	public function show():Void;
	/**
		Prevents this node from being rendered. Equivalent to setting [member visible] to [code]false[/code]. This is the opposite of [method show].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("hide")
	public function hide():Void;
	/**
		If [code]true[/code], the node will receive [constant NOTIFICATION_LOCAL_TRANSFORM_CHANGED] whenever [member transform] changes.
		[b]Note:[/b] Some 3D nodes such as [CSGShape3D] or [CollisionShape3D] automatically enable this to function correctly.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_notify_local_transform")
	public function set_notify_local_transform(enable:Bool):Void;
	/**
		Returns [code]true[/code] if the node receives [constant NOTIFICATION_LOCAL_TRANSFORM_CHANGED] whenever [member transform] changes. This is enabled with [method set_notify_local_transform].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_local_transform_notification_enabled")
	public function is_local_transform_notification_enabled():Bool;
	/**
		If [code]true[/code], the node will receive [constant NOTIFICATION_TRANSFORM_CHANGED] whenever [member global_transform] changes.
		[b]Note:[/b] Most 3D nodes such as [VisualInstance3D] or [CollisionObject3D] automatically enable this to function correctly.
		[b]Note:[/b] In the editor, nodes will propagate this notification to their children if a gizmo is attached (see [method add_gizmo]).
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_notify_transform")
	public function set_notify_transform(enable:Bool):Void;
	/**
		Returns [code]true[/code] if the node receives [constant NOTIFICATION_TRANSFORM_CHANGED] whenever [member global_transform] changes. This is enabled with [method set_notify_transform].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_transform_notification_enabled")
	public function is_transform_notification_enabled():Bool;
	/**
		Rotates this node's [member basis] around the [param axis] by the given [param angle], in radians. This operation is calculated in parent space (relative to the parent) and preserves the [member position].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3436291937.)
	@:hash_compatibility(null)
	@:nativeName("rotate")
	@:argMeta(1, ":meta"("float"))
	public function rotate(axis:godot.Vector3, @:meta("float") angle:Float):Void;
	/**
		Rotates this node's [member global_basis] around the global [param axis] by the given [param angle], in radians. This operation is calculated in global space (relative to the world) and preserves the [member global_position].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3436291937.)
	@:hash_compatibility(null)
	@:nativeName("global_rotate")
	@:argMeta(1, ":meta"("float"))
	public function global_rotate(axis:godot.Vector3, @:meta("float") angle:Float):Void;
	/**
		Scales this node's [member global_basis] by the given [param scale] factor. This operation is calculated in global space (relative to the world) and preserves the [member global_position].
		[b]Note:[/b] This method is not to be confused with the [member scale] property.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3460891852.)
	@:hash_compatibility(null)
	@:nativeName("global_scale")
	public function global_scale(scale:godot.Vector3):Void;
	/**
		Adds the given translation [param offset] to the node's [member global_position] in global space (relative to the world).
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3460891852.)
	@:hash_compatibility(null)
	@:nativeName("global_translate")
	public function global_translate(offset:godot.Vector3):Void;
	/**
		Rotates this node's [member basis] around the [param axis] by the given [param angle], in radians. This operation is calculated in local space (relative to this node) and preserves the [member position].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3436291937.)
	@:hash_compatibility(null)
	@:nativeName("rotate_object_local")
	@:argMeta(1, ":meta"("float"))
	public function rotate_object_local(axis:godot.Vector3, @:meta("float") angle:Float):Void;
	/**
		Scales this node's [member basis] by the given [param scale] factor. This operation is calculated in local space (relative to this node) and preserves the [member position].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3460891852.)
	@:hash_compatibility(null)
	@:nativeName("scale_object_local")
	public function scale_object_local(scale:godot.Vector3):Void;
	/**
		Adds the given translation [param offset] to the node's position, in local space (relative to this node).
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3460891852.)
	@:hash_compatibility(null)
	@:nativeName("translate_object_local")
	public function translate_object_local(offset:godot.Vector3):Void;
	/**
		Rotates this node's [member basis] around the X axis by the given [param angle], in radians. This operation is calculated in parent space (relative to the parent) and preserves the [member position].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("rotate_x")
	@:argMeta(0, ":meta"("float"))
	public function rotate_x(@:meta("float") angle:Float):Void;
	/**
		Rotates this node's [member basis] around the Y axis by the given [param angle], in radians. This operation is calculated in parent space (relative to the parent) and preserves the [member position].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("rotate_y")
	@:argMeta(0, ":meta"("float"))
	public function rotate_y(@:meta("float") angle:Float):Void;
	/**
		Rotates this node's [member basis] around the Z axis by the given [param angle], in radians. This operation is calculated in parent space (relative to the parent) and preserves the [member position].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("rotate_z")
	@:argMeta(0, ":meta"("float"))
	public function rotate_z(@:meta("float") angle:Float):Void;
	/**
		Adds the given translation [param offset] to the node's position, in local space (relative to this node).
		[b]Note:[/b] Prefer using [method translate_object_local], instead, as this method may be changed in a future release.
		[b]Note:[/b] Despite the naming convention, this operation is [b]not[/b] calculated in parent space for compatibility reasons. To translate in parent space, add [param offset] to the [member position] ([code]node_3d.position += offset[/code]).
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3460891852.)
	@:hash_compatibility(null)
	@:nativeName("translate")
	public function translate(offset:godot.Vector3):Void;
	/**
		Orthonormalizes this node's [member basis]. This method sets this node's [member scale] to [constant Vector3.ONE] (or its negative counterpart), but preserves the [member position] and [member rotation]. See also [method Transform3D.orthonormalized].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("orthonormalize")
	public function orthonormalize():Void;
	/**
		Sets this node's [member transform] to [constant Transform3D.IDENTITY], which resets all transformations in parent space ([member position], [member rotation], and [member scale]).
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("set_identity")
	public function set_identity():Void;
	/**
		Rotates the node so that the local forward axis (-Z, [constant Vector3.FORWARD]) points toward the [param target] position. This operation is calculated in global space (relative to the world).
		The local up axis (+Y) points as close to the [param up] vector as possible while staying perpendicular to the local forward axis. The resulting transform is orthogonal, and the scale is preserved. Non-uniform scaling may not work correctly.
		The [param target] position cannot be the same as the node's position, the [param up] vector cannot be [constant Vector3.ZERO]. Furthermore, the direction from the node's position to the [param target] position cannot be parallel to the [param up] vector, to avoid an unintended rotation around the local Z axis.
		If [param use_model_front] is [code]true[/code], the +Z axis (asset front) is treated as forward (implies +X is left) and points toward the [param target] position. By default, the -Z axis (camera forward) is treated as forward (implies +X is right).
		[b]Note:[/b] This method fails if the node is not in the scene tree. If necessary, use [method look_at_from_position] instead.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2882425029.)
	@:hash_compatibility([3123400617.])
	@:nativeName("look_at")
	@:argMeta(1, ":default_value"("Vector3(0, 1, 0)"))
	#if gdscript @:argMeta(1, ":noNullPad"("Vector3(0, 1, 0)")) #end
	@:argMeta(2, ":default_value"("false"))
	#if gdscript @:argMeta(2, ":noNullPad"("false")) #end
	public function look_at(target:godot.Vector3, @:default_value("Vector3(0, 1, 0)") #if gdscript @:noNullPad("Vector3(0, 1, 0)") #end ?up:godot.Vector3, @:default_value("false") #if gdscript @:noNullPad("false") #end use_model_front:Bool = false):Void;
	/**
		Moves the node to the specified [param position], then rotates the node to point toward the [param target] position, similar to [method look_at]. This operation is calculated in global space (relative to the world).
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2086826090)
	@:hash_compatibility([4067663783.])
	@:nativeName("look_at_from_position")
	@:argMeta(2, ":default_value"("Vector3(0, 1, 0)"))
	#if gdscript @:argMeta(2, ":noNullPad"("Vector3(0, 1, 0)")) #end
	@:argMeta(3, ":default_value"("false"))
	#if gdscript @:argMeta(3, ":noNullPad"("false")) #end
	public function look_at_from_position(position:godot.Vector3, target:godot.Vector3, @:default_value("Vector3(0, 1, 0)") #if gdscript @:noNullPad("Vector3(0, 1, 0)") #end ?up:godot.Vector3, @:default_value("false") #if gdscript @:noNullPad("false") #end use_model_front:Bool = false):Void;
	/**
		Returns the [param global_point] converted from global space to this node's local space. This is the opposite of [method to_global].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(192990374)
	@:hash_compatibility(null)
	@:nativeName("to_local")
	public function to_local(global_point:godot.Vector3):godot.Vector3;
	/**
		Returns the [param local_point] converted from this node's local space to global space. This is the opposite of [method to_local].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(192990374)
	@:hash_compatibility(null)
	@:nativeName("to_global")
	public function to_global(local_point:godot.Vector3):godot.Vector3;
	/**
		Emitted when this node's visibility changes (see [member visible] and [method is_visible_in_tree]).
		This signal is emitted [i]after[/i] the related [constant NOTIFICATION_VISIBILITY_CHANGED] notification.
	**/
	@:signal
	@:nativeName("visibility_changed")
	public var visibility_changed : godot.Signal;
}