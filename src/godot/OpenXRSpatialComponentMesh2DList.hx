/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	Object for storing the queries 2D mesh result data when calling [method OpenXRSpatialEntityExtension.query_snapshot].
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(true) @:is_instantiable(true) @:api_type("core") @:is_resource(true) @:is_node(false) extern class OpenXRSpatialComponentMesh2DList extends godot.OpenXRSpatialComponentData {
	public function new();
	/**
		Returns the transform for positioning our mesh for the entity at this [param index].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1965739696)
	@:hash_compatibility(null)
	@:nativeName("get_transform")
	@:argMeta(0, ":meta"("int64"))
	public function get_transform(@:meta("int64") index:Int):godot.Transform3D;
	/**
		Returns the mesh vertices for the entity at this [param index].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(110850971)
	@:hash_compatibility(null)
	@:nativeName("get_vertices")
	@:argMeta(1, ":meta"("int64"))
	public function get_vertices(snapshot:godot.RID, @:meta("int64") index:Int):godot.PackedVector2Array;
	/**
		Returns the mesh indices for the entity at this [param index].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3393655756.)
	@:hash_compatibility(null)
	@:nativeName("get_indices")
	@:argMeta(1, ":meta"("int64"))
	public function get_indices(snapshot:godot.RID, @:meta("int64") index:Int):godot.PackedInt32Array;
}