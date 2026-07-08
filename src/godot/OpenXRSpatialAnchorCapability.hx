/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	This is an internal class that handles the OpenXR anchor spatial entity extension.
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(false) @:is_instantiable(true) @:api_type("core") @:is_resource(false) @:is_node(false) extern class OpenXRSpatialAnchorCapability extends godot.OpenXRExtensionWrapper {
	public function new();
	/**
		Returns [code]true[/code] if spatial anchors are supported by the hardware. Only returns a valid value after OpenXR has been initialized.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2240911060.)
	@:hash_compatibility(null)
	@:nativeName("is_spatial_anchor_supported")
	public function is_spatial_anchor_supported():Bool;
	/**
		Returns [code]true[/code] if persistent spatial anchors are supported by the hardware. Only returns a valid value after OpenXR has been initialized.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2240911060.)
	@:hash_compatibility(null)
	@:nativeName("is_spatial_persistence_supported")
	public function is_spatial_persistence_supported():Bool;
	/**
		Returns [code]true[/code] if this persistence scope is supported by our spatial anchor capability.
		[b]Note:[/b] Only valid after an OpenXR instance has been created.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3651771626.)
	@:hash_compatibility(null)
	@:nativeName("is_persistence_scope_supported")
	public function is_persistence_scope_supported(scope:godot.OpenXRSpatialAnchorCapability_PersistenceScope):Bool;
	/**
		Calls [method create_persistence_context] with a configuration that likely works with the XR runtime.
		[param user_callback] is called when the context is created.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1401033661)
	@:hash_compatibility(null)
	@:nativeName("create_default_persistence_context")
	@:argMeta(0, ":default_value"("Callable()"))
	#if gdscript @:argMeta(0, ":noNullPad"("Callable()")) #end
	public function create_default_persistence_context(@:default_value("Callable()") #if gdscript @:noNullPad("Callable()") #end ?user_callback:godot.Callable):godot.OpenXRFutureResult;
	/**
		Creates a new persistence context for storing persistent data.
		[b]Note:[/b] This is an asynchronous method and returns an [OpenXRFutureResult] object with which to track the status, discarding this object will not cancel the creation process. On success [param user_callback] will be called if specified. The result value for this function is the [RID] for our persistence context.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(856276630)
	@:hash_compatibility(null)
	@:nativeName("create_persistence_context")
	@:argMeta(1, ":default_value"("Callable()"))
	#if gdscript @:argMeta(1, ":noNullPad"("Callable()")) #end
	public function create_persistence_context(scope:godot.OpenXRSpatialAnchorCapability_PersistenceScope, @:default_value("Callable()") #if gdscript @:noNullPad("Callable()") #end ?user_callback:godot.Callable):godot.OpenXRFutureResult;
	/**
		Returns the internal handle for this persistence context.
		[b]Note:[/b] For GDExtension implementations.
	**/
	@:return_value_meta("uint64")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2198884583.)
	@:hash_compatibility(null)
	@:nativeName("get_persistence_context_handle")
	public function get_persistence_context_handle(persistence_context:godot.RID):Int;
	/**
		Frees a persistence context previously created with [method create_persistence_context].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2722037293.)
	@:hash_compatibility(null)
	@:nativeName("free_persistence_context")
	public function free_persistence_context(persistence_context:godot.RID):Void;
	/**
		Creates a new anchor that will be tracked by the XR runtime. The [param transform] should be a transform in the local space of your [XROrigin3D] node. If [param spatial_context] is not specified the default will be used, this requires [member ProjectSettings.xr/openxr/extensions/spatial_entity/enable_builtin_anchor_detection] to be set. The returned tracker will track the location in case our reference space changes.
		[param next] must be a valid next object for the [code]XrSpatialAnchorCreateInfoEXT[/code] chain.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4088043487.)
	@:hash_compatibility([607100373])
	@:nativeName("create_new_anchor")
	@:argMeta(1, ":default_value"("RID()"))
	#if gdscript @:argMeta(1, ":noNullPad"("RID()")) #end
	@:argMeta(2, ":default_value"("null"))
	#if gdscript @:argMeta(2, ":noNullPad"("null")) #end
	public function create_new_anchor(transform:godot.Transform3D, @:default_value("RID()") #if gdscript @:noNullPad("RID()") #end ?spatial_context:godot.RID, @:default_value("null") #if gdscript @:noNullPad("null") #end next:godot.OpenXRStructureBase = null):godot.OpenXRAnchorTracker;
	/**
		Remove an anchor previously created with [method create_new_anchor]. If this anchor was persistent you must first call [method unpersist_anchor] and await its callback.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3579451518.)
	@:hash_compatibility(null)
	@:nativeName("remove_anchor")
	public function remove_anchor(anchor_tracker:godot.OpenXRAnchorTracker):Void;
	/**
		Changes this anchor into a persistent anchor. This means its location will be stored on the device and the anchor will be restored the next time your application starts. If [param persistence_context] is not specified the default will be used, this requires [member ProjectSettings.xr/openxr/extensions/spatial_entity/enable_builtin_anchor_detection] to be set.
		[b]Note:[/b] This is an asynchronous method and returns an [OpenXRFutureResult] object with which to track the status, discarding this object will not cancel the creation process. On success [param user_callback] will be called if specified. The result value for this function is a boolean which will be set to [code]true[/code] on successful completion.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4244202513.)
	@:hash_compatibility(null)
	@:nativeName("persist_anchor")
	@:argMeta(1, ":default_value"("RID()"))
	#if gdscript @:argMeta(1, ":noNullPad"("RID()")) #end
	@:argMeta(2, ":default_value"("Callable()"))
	#if gdscript @:argMeta(2, ":noNullPad"("Callable()")) #end
	public function persist_anchor(anchor_tracker:godot.OpenXRAnchorTracker, @:default_value("RID()") #if gdscript @:noNullPad("RID()") #end ?persistence_context:godot.RID, @:default_value("Callable()") #if gdscript @:noNullPad("Callable()") #end ?user_callback:godot.Callable):godot.OpenXRFutureResult;
	/**
		Removes the persistent data from this anchor. The runtime will not recreate the anchor when your application restarts. If [param persistence_context] is not specified the default will be used, this requires [member ProjectSettings.xr/openxr/extensions/spatial_entity/enabled] to be set.
		[b]Note:[/b] This is an asynchronous method and returns an [OpenXRFutureResult] object with which to track the status, discarding this object will not cancel the creation process. On success [param user_callback] will be called if specified. The result value for this function is a boolean which will be set to [code]true[/code] on successful completion.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4244202513.)
	@:hash_compatibility(null)
	@:nativeName("unpersist_anchor")
	@:argMeta(1, ":default_value"("RID()"))
	#if gdscript @:argMeta(1, ":noNullPad"("RID()")) #end
	@:argMeta(2, ":default_value"("Callable()"))
	#if gdscript @:argMeta(2, ":noNullPad"("Callable()")) #end
	public function unpersist_anchor(anchor_tracker:godot.OpenXRAnchorTracker, @:default_value("RID()") #if gdscript @:noNullPad("RID()") #end ?persistence_context:godot.RID, @:default_value("Callable()") #if gdscript @:noNullPad("Callable()") #end ?user_callback:godot.Callable):godot.OpenXRFutureResult;
	/**
		Calls [method OpenXRSpatialEntityExtension.discover_spatial_entities] and [method OpenXRSpatialEntityExtension.query_snapshot] with the anchor entities associated with [param spatial_context].
		[param component_data] are the [OpenXRSpatialComponentData]s to discover for this anchor capability.
		If [param next_snapshot_create] is non-null, then pass this to the [code]next[/code] parameter in [method OpenXRSpatialEntityExtension.discover_spatial_entities].
		If [param next_snapshot_query] is non-null, then pass this to the [code]next[/code] parameter in [method OpenXRSpatialEntityExtension.query_snapshot].
		[param user_callback], when non-null, is called with two parameters usually twice. The first parameter is the [RID] of the discovery snapshot and the second parameter is a boolean where [code]false[/code] indicates the discovery snapshot is about to be processed, and [code]true[/code] indicates the discovery snapshot has been processed and [param component_data] has valid data. The second call is skipped if an error was encountered.
		The returned [OpenXRFutureResult] is identical to the return from [method OpenXRSpatialEntityExtension.discover_spatial_entities].
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3452714169.)
	@:hash_compatibility(null)
	@:nativeName("start_entity_discovery")
	@:argMeta(2, ":default_value"("null"))
	#if gdscript @:argMeta(2, ":noNullPad"("null")) #end
	@:argMeta(3, ":default_value"("null"))
	#if gdscript @:argMeta(3, ":noNullPad"("null")) #end
	@:argMeta(4, ":default_value"("Callable()"))
	#if gdscript @:argMeta(4, ":noNullPad"("Callable()")) #end
	public function start_entity_discovery(spatial_context:godot.RID, component_data:Array<godot.OpenXRSpatialComponentData>, @:default_value("null") #if gdscript @:noNullPad("null") #end next_snapshot_create:godot.OpenXRStructureBase = null, @:default_value("null") #if gdscript @:noNullPad("null") #end next_snapshot_query:godot.OpenXRStructureBase = null, @:default_value("Callable()") #if gdscript @:noNullPad("Callable()") #end ?user_callback:godot.Callable):godot.OpenXRFutureResult;
	/**
		Calls [method OpenXRSpatialEntityExtension.update_spatial_entities] and [method OpenXRSpatialEntityExtension.query_snapshot] with the anchor entities associated with [param spatial_context].
		[param component_data] are the [OpenXRSpatialComponentData]s to update for this anchor capability.
		If [param next_snapshot_create] is non-null, then pass this to the [code]next[/code] parameter in [method OpenXRSpatialEntityExtension.update_spatial_entities].
		If [param next_snapshot_query] is non-null, then pass this to the [code]next[/code] parameter in [method OpenXRSpatialEntityExtension.query_snapshot].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3138044275.)
	@:hash_compatibility(null)
	@:nativeName("do_entity_update")
	@:argMeta(2, ":default_value"("null"))
	#if gdscript @:argMeta(2, ":noNullPad"("null")) #end
	@:argMeta(3, ":default_value"("null"))
	#if gdscript @:argMeta(3, ":noNullPad"("null")) #end
	public function do_entity_update(spatial_context:godot.RID, component_data:Array<godot.OpenXRSpatialComponentData>, @:default_value("null") #if gdscript @:noNullPad("null") #end next_snapshot_create:godot.OpenXRStructureBase = null, @:default_value("null") #if gdscript @:noNullPad("null") #end next_snapshot_query:godot.OpenXRStructureBase = null):Void;
}