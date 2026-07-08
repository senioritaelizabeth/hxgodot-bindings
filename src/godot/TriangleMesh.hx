/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	Creates a bounding volume hierarchy (BVH) tree structure around triangle geometry.
	The triangle BVH tree can be used for efficient intersection queries without involving a physics engine.
	For example, this can be used in editor tools to select objects with complex shapes based on the mouse cursor position.
	[b]Performance:[/b] Creating the BVH tree for complex geometry is a slow process and best done in a background thread.
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(true) @:is_instantiable(true) @:api_type("core") @:is_resource(true) @:is_node(false) extern class TriangleMesh extends godot.RefCounted {
	public function new();
	/**
		Creates the BVH tree from an array of faces. Each 3 vertices of the input [param faces] array represent one triangle (face).
		Returns [code]true[/code] if the tree is successfully built, [code]false[/code] otherwise.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2637816732.)
	@:hash_compatibility(null)
	@:nativeName("create_from_faces")
	public function create_from_faces(faces:godot.PackedVector3Array):Bool;
	/**
		Returns a copy of the geometry faces. Each 3 vertices of the array represent one triangle (face).
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(497664490)
	@:hash_compatibility(null)
	@:nativeName("get_faces")
	public function get_faces():godot.PackedVector3Array;
	/**
		Tests for intersection with a segment going from [param begin] to [param end].
		If an intersection with a triangle happens returns a [Dictionary] with the following fields:
		[code]position[/code]: The position on the intersected triangle.
		[code]normal[/code]: The normal of the intersected triangle.
		[code]face_index[/code]: The index of the intersected triangle.
		Returns an empty [Dictionary] if no intersection happens.
		See also [method intersect_ray], which is similar but uses an infinite-length ray.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3648293151.)
	@:hash_compatibility(null)
	@:nativeName("intersect_segment")
	public function intersect_segment(begin:godot.Vector3, end:godot.Vector3):godot.Dictionary;
	/**
		Tests for intersection with a ray starting at [param begin] and facing [param dir] and extending toward infinity.
		If an intersection with a triangle happens, returns a [Dictionary] with the following fields:
		[code]position[/code]: The position on the intersected triangle.
		[code]normal[/code]: The normal of the intersected triangle.
		[code]face_index[/code]: The index of the intersected triangle.
		Returns an empty [Dictionary] if no intersection happens.
		See also [method intersect_segment], which is similar but uses a finite-length segment.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3648293151.)
	@:hash_compatibility(null)
	@:nativeName("intersect_ray")
	public function intersect_ray(begin:godot.Vector3, dir:godot.Vector3):godot.Dictionary;
}