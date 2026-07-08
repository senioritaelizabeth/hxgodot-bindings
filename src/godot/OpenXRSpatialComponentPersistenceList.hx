/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	Object for storing the query persistence result data when calling [method OpenXRSpatialEntityExtension.query_snapshot].
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(true) @:is_instantiable(true) @:api_type("core") @:is_resource(true) @:is_node(false) extern class OpenXRSpatialComponentPersistenceList extends godot.OpenXRSpatialComponentData {
	public function new();
	/**
		Returns the persistent uuid for the entity at this [param index].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(844755477)
	@:hash_compatibility(null)
	@:nativeName("get_persistent_uuid")
	@:argMeta(0, ":meta"("int64"))
	public function get_persistent_uuid(@:meta("int64") index:Int):String;
	/**
		Returns the persistent state ([code]XrSpatialPersistenceStateEXT[/code]) for the entity at this [param index].
	**/
	@:return_value_meta("uint64")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(923996154)
	@:hash_compatibility(null)
	@:nativeName("get_persistent_state")
	@:argMeta(0, ":meta"("int64"))
	public function get_persistent_state(@:meta("int64") index:Int):Int;
}