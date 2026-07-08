/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	This class handles the OpenXR marker tracking spatial entity extension.
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(false) @:is_instantiable(true) @:api_type("core") @:is_resource(false) @:is_node(false) extern class OpenXRSpatialMarkerTrackingCapability extends godot.OpenXRExtensionWrapper {
	public function new();
	/**
		Returns [code]true[/code] if QR code marker tracking is supported by the current device.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2240911060.)
	@:hash_compatibility(null)
	@:nativeName("is_qrcode_supported")
	public function is_qrcode_supported():Bool;
	/**
		Returns [code]true[/code] if micro QR code marker tracking is supported by the current device.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2240911060.)
	@:hash_compatibility(null)
	@:nativeName("is_micro_qrcode_supported")
	public function is_micro_qrcode_supported():Bool;
	/**
		Returns [code]true[/code] if Aruco marker tracking is supported by the current device.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2240911060.)
	@:hash_compatibility(null)
	@:nativeName("is_aruco_supported")
	public function is_aruco_supported():Bool;
	/**
		Returns [code]true[/code] if April tag marker tracking is supported by the current device.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2240911060.)
	@:hash_compatibility(null)
	@:nativeName("is_april_tag_supported")
	public function is_april_tag_supported():Bool;
	/**
		Calls [method OpenXRSpatialEntityExtension.discover_spatial_entities] and [method OpenXRSpatialEntityExtension.query_snapshot] with the marker entities associated with [param spatial_context].
		[param component_data] are the [OpenXRSpatialComponentData]s to discover for this marker capability.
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
		Calls [method OpenXRSpatialEntityExtension.update_spatial_entities] and [method OpenXRSpatialEntityExtension.query_snapshot] with the marker entities associated with [param spatial_context].
		[param component_data] are the [OpenXRSpatialComponentData]s to update for this marker capability.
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