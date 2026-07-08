/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	These are trackers created and managed by OpenXR's spatial entity extensions that give access to specific data related to OpenXR's spatial entities. They will always be of type [code]TRACKER_ANCHOR[/code].
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(true) @:is_instantiable(true) @:api_type("core") @:is_resource(true) @:is_node(false) extern class OpenXRSpatialEntityTracker extends godot.XRPositionalTracker {
	public function new();
#if use_properties
	/**
		The spatial entity associated with this tracker.
	**/
	@:index(null)
	@:getter("get_entity")
	@:setter("set_entity")
	@:reassignOnSubfieldEdit(set_entity_impl)
	public var entity(get, set) : godot.RID;
#else

	/**
		The spatial entity associated with this tracker.
	**/
	@:index(null)
	@:getter("get_entity")
	@:setter("set_entity")
	public var entity : godot.RID;
#end
#if !use_properties
	/**
		The spatial tracking state for this tracker.
	**/
	@:index(null)
	@:getter("get_spatial_tracking_state")
	@:setter("set_spatial_tracking_state")
	public var spatial_tracking_state : Int;
#end
	/**
		Sets the spatial context used to create this tracker.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2722037293.)
	@:hash_compatibility(null)
	@:nativeName("set_spatial_context")
	public function set_spatial_context(spatial_context:godot.RID):Void;
	/**
		Gets the spatial context used to create this [OpenXRSpatialEntityTracker].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2944877500.)
	@:hash_compatibility(null)
	@:nativeName("get_spatial_context")
	public function get_spatial_context():godot.RID;
#if use_properties
	public extern inline function set_entity(v: godot.RID): godot.RID {
		set_entity_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2722037293.)
	@:hash_compatibility(null)
	@:nativeName("set_entity")
	@:native("set_entity")
	public function set_entity_impl(entity:godot.RID):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2722037293.)
	@:hash_compatibility(null)
	@:nativeName("set_entity")
	public function set_entity(entity:godot.RID):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2944877500.)
	@:hash_compatibility(null)
	@:nativeName("get_entity")
	public function get_entity():godot.RID;
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2170234447.)
	@:hash_compatibility(null)
	@:nativeName("set_spatial_tracking_state")
	public function set_spatial_tracking_state(spatial_tracking_state:godot.OpenXRSpatialEntityTracker_EntityTrackingState):Void;
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3351876560.)
	@:hash_compatibility(null)
	@:nativeName("get_spatial_tracking_state")
	public function get_spatial_tracking_state():godot.OpenXRSpatialEntityTracker_EntityTrackingState;
	/**
		Gets the head [OpenXRStructureBase] in the next-chain.
		See also [method add_next] and [method remove_next].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2798796760.)
	@:hash_compatibility(null)
	@:nativeName("get_next")
	public function get_next():godot.OpenXRStructureBase;
	/**
		Adds a new [OpenXRStructureBase] to the next-chain.
		[method get_next] will return this [param next] until either [method add_next] is called again or it's removed in [method remove_next].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(334698771)
	@:hash_compatibility(null)
	@:nativeName("add_next")
	public function add_next(next:godot.OpenXRStructureBase):Void;
	/**
		Removes a [param next] object previously added in [method add_next] from the next-chain.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(334698771)
	@:hash_compatibility(null)
	@:nativeName("remove_next")
	public function remove_next(next:godot.OpenXRStructureBase):Void;
	/**
		Emitted when the next-chain changes, from either [method add_next] or [method remove_next].
	**/
	@:signal
	@:nativeName("next_changed")
	public var next_changed : godot.Signal;
	/**
		Signal arguments: (spatial_tracking_state: int)
		
		
	**/
	@:signal
	@:nativeName("spatial_tracking_state_changed")
	@:signal_arg(0, "spatial_tracking_state", "int")
	public var spatial_tracking_state_changed : godot.Signal;
}