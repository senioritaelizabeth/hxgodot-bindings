/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	Container for parsed source geometry data used in navigation mesh baking.
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(true) @:is_instantiable(true) @:api_type("core") @:is_resource(true) @:is_node(false) extern class NavigationMeshSourceGeometryData3D extends godot.Resource {
	public function new();
#if !use_properties
	@:index(null)
	@:getter("get_vertices")
	@:setter("set_vertices")
	public var vertices : godot.PackedVector3Array;
#end
#if use_properties
	@:index(null)
	@:getter("get_indices")
	@:setter("set_indices")
	@:reassignOnSubfieldEdit(set_indices_impl)
	public var indices(get, set) : godot.PackedInt32Array;
#else

	@:index(null)
	@:getter("get_indices")
	@:setter("set_indices")
	public var indices : godot.PackedInt32Array;
#end
#if use_properties
	@:index(null)
	@:getter("get_projected_obstructions")
	@:setter("set_projected_obstructions")
	@:reassignOnSubfieldEdit(set_projected_obstructions_impl)
	public var projected_obstructions(get, set) : GodotArray;
#else

	@:index(null)
	@:getter("get_projected_obstructions")
	@:setter("set_projected_obstructions")
	public var projected_obstructions : GodotArray;
#end
	/**
		Sets the parsed source geometry data vertices. The vertices need to be matched with appropriated indices.
		[b]Warning:[/b] Inappropriate data can crash the baking process of the involved third-party libraries.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2899603908.)
	@:hash_compatibility(null)
	@:nativeName("set_vertices")
	public function set_vertices(vertices:godot.PackedFloat32Array):Void;
	/**
		Returns the parsed source geometry data vertices array.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(675695659)
	@:hash_compatibility(null)
	@:nativeName("get_vertices")
	public function get_vertices():godot.PackedFloat32Array;
#if use_properties
	public extern inline function set_indices(v: godot.PackedInt32Array): godot.PackedInt32Array {
		set_indices_impl(cast v);
		return v;
	}

	/**
		Sets the parsed source geometry data indices. The indices need to be matched with appropriated vertices.
		[b]Warning:[/b] Inappropriate data can crash the baking process of the involved third-party libraries.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3614634198.)
	@:hash_compatibility(null)
	@:nativeName("set_indices")
	@:native("set_indices")
	public function set_indices_impl(indices:godot.PackedInt32Array):Void;

#else

	/**
		Sets the parsed source geometry data indices. The indices need to be matched with appropriated vertices.
		[b]Warning:[/b] Inappropriate data can crash the baking process of the involved third-party libraries.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3614634198.)
	@:hash_compatibility(null)
	@:nativeName("set_indices")
	public function set_indices(indices:godot.PackedInt32Array):Void;

#end
	/**
		Returns the parsed source geometry data indices array.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1930428628)
	@:hash_compatibility(null)
	@:nativeName("get_indices")
	public function get_indices():godot.PackedInt32Array;
	/**
		Appends arrays of [param vertices] and [param indices] at the end of the existing arrays. Adds the existing index as an offset to the appended indices.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3117535015.)
	@:hash_compatibility(null)
	@:nativeName("append_arrays")
	public function append_arrays(vertices:godot.PackedFloat32Array, indices:godot.PackedInt32Array):Void;
	/**
		Clears the internal data.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("clear")
	public function clear():Void;
	/**
		Returns [code]true[/code] when parsed source geometry data exists.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2240911060.)
	@:hash_compatibility(null)
	@:nativeName("has_data")
	public function has_data():Bool;
	/**
		Adds the geometry data of a [Mesh] resource to the navigation mesh baking data. The mesh must have valid triangulated mesh data to be considered. Since [NavigationMesh] resources have no transform, all vertex positions need to be offset by the node's transform using [param xform].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(975462459)
	@:hash_compatibility(null)
	@:nativeName("add_mesh")
	public function add_mesh(mesh:godot.Mesh, xform:godot.Transform3D):Void;
	/**
		Adds an [Array] the size of [constant Mesh.ARRAY_MAX] and with vertices at index [constant Mesh.ARRAY_VERTEX] and indices at index [constant Mesh.ARRAY_INDEX] to the navigation mesh baking data. The array must have valid triangulated mesh data to be considered. Since [NavigationMesh] resources have no transform, all vertex positions need to be offset by the node's transform using [param xform].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4235710913.)
	@:hash_compatibility(null)
	@:nativeName("add_mesh_array")
	public function add_mesh_array(mesh_array:GodotArray, xform:godot.Transform3D):Void;
	/**
		Adds an array of vertex positions to the geometry data for navigation mesh baking to form triangulated faces. For each face the array must have three vertex positions in clockwise winding order. Since [NavigationMesh] resources have no transform, all vertex positions need to be offset by the node's transform using [param xform].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1440358797)
	@:hash_compatibility(null)
	@:nativeName("add_faces")
	public function add_faces(faces:godot.PackedVector3Array, xform:godot.Transform3D):Void;
	/**
		Adds the geometry data of another [NavigationMeshSourceGeometryData3D] to the navigation mesh baking data.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(655828145)
	@:hash_compatibility(null)
	@:nativeName("merge")
	public function merge(other_geometry:godot.NavigationMeshSourceGeometryData3D):Void;
	/**
		Adds a projected obstruction shape to the source geometry. The [param vertices] are considered projected on an xz-axes plane, placed at the global y-axis [param elevation] and extruded by [param height]. If [param carve] is [code]true[/code] the carved shape will not be affected by additional offsets (e.g. agent radius) of the navigation mesh baking process.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3351846707.)
	@:hash_compatibility(null)
	@:nativeName("add_projected_obstruction")
	@:argMeta(1, ":meta"("float"))
	@:argMeta(2, ":meta"("float"))
	public function add_projected_obstruction(vertices:godot.PackedVector3Array, @:meta("float") elevation:Float, @:meta("float") height:Float, carve:Bool):Void;
	/**
		Clears all projected obstructions.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("clear_projected_obstructions")
	public function clear_projected_obstructions():Void;
#if use_properties
	public extern inline function set_projected_obstructions(v: GodotArray): GodotArray {
		set_projected_obstructions_impl(cast v);
		return v;
	}

	/**
		Sets the projected obstructions with an Array of Dictionaries with the following key value pairs:
		[codeblocks]
		[gdscript]
		"vertices" : PackedFloat32Array
		"elevation" : float
		"height" : float
		"carve" : bool
		[/gdscript]
		[/codeblocks]
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(381264803)
	@:hash_compatibility(null)
	@:nativeName("set_projected_obstructions")
	@:native("set_projected_obstructions")
	public function set_projected_obstructions_impl(projected_obstructions:GodotArray):Void;

#else

	/**
		Sets the projected obstructions with an Array of Dictionaries with the following key value pairs:
		[codeblocks]
		[gdscript]
		"vertices" : PackedFloat32Array
		"elevation" : float
		"height" : float
		"carve" : bool
		[/gdscript]
		[/codeblocks]
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(381264803)
	@:hash_compatibility(null)
	@:nativeName("set_projected_obstructions")
	public function set_projected_obstructions(projected_obstructions:GodotArray):Void;

#end
	/**
		Returns the projected obstructions as an [Array] of dictionaries. Each [Dictionary] contains the following entries:
		- [code]vertices[/code] - A [PackedFloat32Array] that defines the outline points of the projected shape.
		- [code]elevation[/code] - A [float] that defines the projected shape placement on the y-axis.
		- [code]height[/code] - A [float] that defines how much the projected shape is extruded along the y-axis.
		- [code]carve[/code] - A [bool] that defines how the obstacle affects the navigation mesh baking. If [code]true[/code] the projected shape will not be affected by addition offsets, e.g. agent radius.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3995934104.)
	@:hash_compatibility(null)
	@:nativeName("get_projected_obstructions")
	public function get_projected_obstructions():GodotArray;
	/**
		Returns an axis-aligned bounding box that covers all the stored geometry data. The bounds are calculated when calling this function with the result cached until further geometry changes are made.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1021181044)
	@:hash_compatibility(null)
	@:nativeName("get_bounds")
	public function get_bounds():godot.AABB;
}