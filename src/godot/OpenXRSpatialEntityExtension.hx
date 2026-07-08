/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	OpenXR extension that handles spatial entities and, when enabled, allows querying those spatial entities. This extension will also automatically manage [XRTracker] objects for static entities.
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(false) @:is_instantiable(true) @:api_type("core") @:is_resource(false) @:is_node(false) extern class OpenXRSpatialEntityExtension extends godot.OpenXRExtensionWrapper {
	public function new();
	/**
		Returns [code]true[/code] if this spatial entity [param capability] is supported by the hardware used.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1940837202)
	@:hash_compatibility(null)
	@:nativeName("supports_capability")
	public function supports_capability(capability:godot.OpenXRSpatialEntityExtension_Capability):Bool;
	/**
		Returns [code]true[/code] if this [param capability] supports the [param component_type].
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(26842779)
	@:hash_compatibility(null)
	@:nativeName("supports_component_type")
	public function supports_component_type(capability:godot.OpenXRSpatialEntityExtension_Capability, component_type:godot.OpenXRSpatialEntityExtension_ComponentType):Bool;
	/**
		Creates a new spatial context that handles entities for the provided capability configurations. [param capability_configurations] is an array of [OpenXRSpatialCapabilityConfigurationBaseHeader] with the needed capability configuration data.
		[param next] is an optional parameter that can contain additional information for creating our spatial context.
		[b]Note:[/b] This is an asynchronous method and returns an [OpenXRFutureResult] object with which to track the status, discarding this object will not cancel the creation process. On success [param user_callback] will be called if specified. The result data for this function is the [RID] for our spatial context.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1874506473)
	@:hash_compatibility(null)
	@:nativeName("create_spatial_context")
	@:argMeta(1, ":default_value"("null"))
	#if gdscript @:argMeta(1, ":noNullPad"("null")) #end
	@:argMeta(2, ":default_value"("Callable()"))
	#if gdscript @:argMeta(2, ":noNullPad"("Callable()")) #end
	public function create_spatial_context(capability_configurations:Array<godot.OpenXRSpatialCapabilityConfigurationBaseHeader>, @:default_value("null") #if gdscript @:noNullPad("null") #end next:godot.OpenXRStructureBase = null, @:default_value("Callable()") #if gdscript @:noNullPad("Callable()") #end ?user_callback:godot.Callable):godot.OpenXRFutureResult;
	/**
		Returns [code]true[/code] if the spatial context finished its creation and is ready to be used.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4155700596.)
	@:hash_compatibility(null)
	@:nativeName("get_spatial_context_ready")
	public function get_spatial_context_ready(spatial_context:godot.RID):Bool;
	/**
		Frees a spatial context previously created when calling [method create_spatial_context]. If the spatial context creation is still ongoing, the asynchronous process is cancelled.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2722037293.)
	@:hash_compatibility(null)
	@:nativeName("free_spatial_context")
	public function free_spatial_context(spatial_context:godot.RID):Void;
	/**
		Returns the OpenXR spatial context handle for this snapshot.
		[b]Note:[/b] This method is intended to be used from GDExtensions that implement spatial entity capability handlers.
	**/
	@:return_value_meta("uint64")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2198884583.)
	@:hash_compatibility(null)
	@:nativeName("get_spatial_context_handle")
	public function get_spatial_context_handle(spatial_context:godot.RID):Int;
	/**
		Convenience method when the caller only has an [Array] of [OpenXRSpatialComponentData] and needs to discover spatial entities.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1830928590)
	@:hash_compatibility(null)
	@:nativeName("discover_spatial_entities_with_component_data")
	@:argMeta(2, ":default_value"("null"))
	#if gdscript @:argMeta(2, ":noNullPad"("null")) #end
	@:argMeta(3, ":default_value"("Callable()"))
	#if gdscript @:argMeta(3, ":noNullPad"("Callable()")) #end
	public function discover_spatial_entities_with_component_data(spatial_context:godot.RID, component_data:Array<godot.OpenXRSpatialComponentData>, @:default_value("null") #if gdscript @:noNullPad("null") #end next:godot.OpenXRStructureBase = null, @:default_value("Callable()") #if gdscript @:noNullPad("Callable()") #end ?user_callback:godot.Callable):godot.OpenXRFutureResult;
	/**
		Starts a new discovery query, this will gather all objects tracked by the [param spatial_context] that have at least one of the component types specified in [param component_types].
		[param next] is an optional parameter that can contain additional information for executing the discovery query.
		[b]Note:[/b] This is an asynchronous method and returns an [OpenXRFutureResult] object with which to track the status, discarding this object will not cancel the discovery process. On success [param user_callback] will be called if specified. The result data for this function is the [RID] for our snapshot.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2252833536.)
	@:hash_compatibility(null)
	@:nativeName("discover_spatial_entities")
	@:argMeta(2, ":default_value"("null"))
	#if gdscript @:argMeta(2, ":noNullPad"("null")) #end
	@:argMeta(3, ":default_value"("Callable()"))
	#if gdscript @:argMeta(3, ":noNullPad"("Callable()")) #end
	public function discover_spatial_entities(spatial_context:godot.RID, component_types:godot.PackedInt64Array, @:default_value("null") #if gdscript @:noNullPad("null") #end next:godot.OpenXRStructureBase = null, @:default_value("Callable()") #if gdscript @:noNullPad("Callable()") #end ?user_callback:godot.Callable):godot.OpenXRFutureResult;
	/**
		Performs a snapshot for a limited number of entities. This is NOT an asynchronous method and will return the snapshot immediately.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3446086438.)
	@:hash_compatibility(null)
	@:nativeName("update_spatial_entities")
	@:argMeta(3, ":default_value"("null"))
	#if gdscript @:argMeta(3, ":noNullPad"("null")) #end
	public function update_spatial_entities(spatial_context:godot.RID, entities:Array<godot.RID>, component_types:godot.PackedInt64Array, @:default_value("null") #if gdscript @:noNullPad("null") #end next:godot.OpenXRStructureBase = null):godot.RID;
	/**
		Frees a spatial snapshot previously created when calling [method discover_spatial_entities]. If the spatial snapshot creation is still ongoing, the asynchronous process is cancelled.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2722037293.)
	@:hash_compatibility(null)
	@:nativeName("free_spatial_snapshot")
	public function free_spatial_snapshot(spatial_snapshot:godot.RID):Void;
	/**
		Returns the OpenXR spatial snapshot handle for this snapshot.
		[b]Note:[/b] This method is intended to be used from GDExtensions that implement spatial entity capability handlers.
	**/
	@:return_value_meta("uint64")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2198884583.)
	@:hash_compatibility(null)
	@:nativeName("get_spatial_snapshot_handle")
	public function get_spatial_snapshot_handle(spatial_snapshot:godot.RID):Int;
	/**
		Returns the spatial context related to this spatial snapshot.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3814569979.)
	@:hash_compatibility(null)
	@:nativeName("get_spatial_snapshot_context")
	public function get_spatial_snapshot_context(spatial_snapshot:godot.RID):godot.RID;
	/**
		Queries the snapshot data. This will find all entities in the snapshot that contain all requested components in [param component_data]. The objects held within [param component_data] will then be populated with the queried data. [param component_data] must always have an object of [OpenXRSpatialQueryResultData] as the first entry.
		[param next] is an optional parameter that can contain additional information passed when setting our query conditions.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(641015484)
	@:hash_compatibility(null)
	@:nativeName("query_snapshot")
	@:argMeta(2, ":default_value"("null"))
	#if gdscript @:argMeta(2, ":noNullPad"("null")) #end
	public function query_snapshot(spatial_snapshot:godot.RID, component_data:Array<godot.OpenXRSpatialComponentData>, @:default_value("null") #if gdscript @:noNullPad("null") #end next:godot.OpenXRStructureBase = null):Bool;
	/**
		Returns a string from a buffer that was retrieved when taking a snapshot.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1464764419)
	@:hash_compatibility(null)
	@:nativeName("get_string")
	@:argMeta(1, ":meta"("uint64"))
	public function get_string(spatial_snapshot:godot.RID, @:meta("uint64") buffer_id:Int):String;
	/**
		Returns a buffer with 8 bit ints from a buffer that was retrieved when taking a snapshot.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3570600051.)
	@:hash_compatibility(null)
	@:nativeName("get_uint8_buffer")
	@:argMeta(1, ":meta"("uint64"))
	public function get_uint8_buffer(spatial_snapshot:godot.RID, @:meta("uint64") buffer_id:Int):godot.PackedByteArray;
	/**
		Returns a buffer with 16 bit ints from a buffer that was retrieved when taking a snapshot.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3393655756.)
	@:hash_compatibility(null)
	@:nativeName("get_uint16_buffer")
	@:argMeta(1, ":meta"("uint64"))
	public function get_uint16_buffer(spatial_snapshot:godot.RID, @:meta("uint64") buffer_id:Int):godot.PackedInt32Array;
	/**
		Returns a buffer with 32 bit ints from a buffer that was retrieved when taking a snapshot.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3393655756.)
	@:hash_compatibility(null)
	@:nativeName("get_uint32_buffer")
	@:argMeta(1, ":meta"("uint64"))
	public function get_uint32_buffer(spatial_snapshot:godot.RID, @:meta("uint64") buffer_id:Int):godot.PackedInt32Array;
	/**
		Returns a buffer with floats from a buffer that was retrieved when taking a snapshot.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2313216651.)
	@:hash_compatibility(null)
	@:nativeName("get_float_buffer")
	@:argMeta(1, ":meta"("uint64"))
	public function get_float_buffer(spatial_snapshot:godot.RID, @:meta("uint64") buffer_id:Int):godot.PackedFloat32Array;
	/**
		Returns a buffer with [Vector2] entries from a buffer that was retrieved when taking a snapshot.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(110850971)
	@:hash_compatibility(null)
	@:nativeName("get_vector2_buffer")
	@:argMeta(1, ":meta"("uint64"))
	public function get_vector2_buffer(spatial_snapshot:godot.RID, @:meta("uint64") buffer_id:Int):godot.PackedVector2Array;
	/**
		Returns a buffer with [Vector3] entries from a buffer that was retrieved when taking a snapshot.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1166453791)
	@:hash_compatibility(null)
	@:nativeName("get_vector3_buffer")
	@:argMeta(1, ":meta"("uint64"))
	public function get_vector3_buffer(spatial_snapshot:godot.RID, @:meta("uint64") buffer_id:Int):godot.PackedVector3Array;
	/**
		Returns the [RID] for the specified spatial entity ID.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(937000113)
	@:hash_compatibility(null)
	@:nativeName("find_spatial_entity")
	@:argMeta(0, ":meta"("uint64"))
	public function find_spatial_entity(@:meta("uint64") entity_id:Int):godot.RID;
	/**
		Registers an entity that was created directly on the OpenXR runtime.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2256026069.)
	@:hash_compatibility(null)
	@:nativeName("add_spatial_entity")
	@:argMeta(1, ":meta"("uint64"))
	@:argMeta(2, ":meta"("uint64"))
	public function add_spatial_entity(spatial_context:godot.RID, @:meta("uint64") entity_id:Int, @:meta("uint64") entity:Int):godot.RID;
	/**
		Creates a new entity for this [param entity_id]. The [param spatial_context] should match the context that discovered the entity.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2233757277.)
	@:hash_compatibility(null)
	@:nativeName("make_spatial_entity")
	@:argMeta(1, ":meta"("uint64"))
	public function make_spatial_entity(spatial_context:godot.RID, @:meta("uint64") entity_id:Int):godot.RID;
	/**
		Returns the internal [code]XrSpatialEntityIdEXT[/code] associated with the entity.
	**/
	@:return_value_meta("uint64")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2198884583.)
	@:hash_compatibility(null)
	@:nativeName("get_spatial_entity_id")
	public function get_spatial_entity_id(entity:godot.RID):Int;
	/**
		Returns the spatial context for this entity.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3814569979.)
	@:hash_compatibility(null)
	@:nativeName("get_spatial_entity_context")
	public function get_spatial_entity_context(entity:godot.RID):godot.RID;
	/**
		Frees an entity previously created when calling [method add_spatial_entity] or [method make_spatial_entity].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2722037293.)
	@:hash_compatibility(null)
	@:nativeName("free_spatial_entity")
	public function free_spatial_entity(entity:godot.RID):Void;
	/**
		Signal arguments: (spatial_context: RID)
		
		Emitted when OpenXR recommends running a discovery query because entities managed by this spatial context have (likely) changed.
	**/
	@:signal
	@:nativeName("spatial_discovery_recommended")
	@:signal_arg(0, "spatial_context", "RID")
	public var spatial_discovery_recommended : godot.Signal;
}