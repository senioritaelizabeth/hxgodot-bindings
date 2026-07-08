/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	Object for storing the queries anchor result data when calling [method OpenXRSpatialEntityExtension.query_snapshot].
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(true) @:is_instantiable(true) @:api_type("core") @:is_resource(true) @:is_node(false) extern class OpenXRSpatialComponentAnchorList extends godot.OpenXRSpatialComponentData {
	public function new();
	/**
		Returns the transform for the entity at this [param index].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1965739696)
	@:hash_compatibility(null)
	@:nativeName("get_entity_pose")
	@:argMeta(0, ":meta"("int64"))
	public function get_entity_pose(@:meta("int64") index:Int):godot.Transform3D;
}