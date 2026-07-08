/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	The [SurfaceTool] is used to construct a [Mesh] by specifying vertex attributes individually. It can be used to construct a [Mesh] from a script. All properties except indices need to be added before calling [method add_vertex]. For example, to add vertex colors and UVs:
	[codeblocks]
	[gdscript]
	var st = SurfaceTool.new()
	st.begin(Mesh.PRIMITIVE_TRIANGLES)
	st.set_color(Color(1, 0, 0))
	st.set_uv(Vector2(0, 0))
	st.add_vertex(Vector3(0, 0, 0))
	[/gdscript]
	[csharp]
	var st = new SurfaceTool();
	st.Begin(Mesh.PrimitiveType.Triangles);
	st.SetColor(new Color(1, 0, 0));
	st.SetUV(new Vector2(0, 0));
	st.AddVertex(new Vector3(0, 0, 0));
	[/csharp]
	[/codeblocks]
	The above [SurfaceTool] now contains one vertex of a triangle which has a UV coordinate and a specified [Color]. If another vertex were added without calling [method set_uv] or [method set_color], then the last values would be used.
	Vertex attributes must be passed [b]before[/b] calling [method add_vertex]. Failure to do so will result in an error when committing the vertex information to a mesh.
	Additionally, the attributes used before the first vertex is added determine the format of the mesh. For example, if you only add UVs to the first vertex, you cannot add color to any of the subsequent vertices.
	See also [ArrayMesh], [ImmediateMesh] and [MeshDataTool] for procedural geometry generation.
	[b]Note:[/b] Godot uses clockwise [url=https://learnopengl.com/Advanced-OpenGL/Face-culling]winding order[/url] for front faces of triangle primitive modes.
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(true) @:is_instantiable(true) @:api_type("core") @:is_resource(true) @:is_node(false) extern class SurfaceTool extends godot.RefCounted {
	public function new();
	/**
		Set to [constant SKIN_8_WEIGHTS] to indicate that up to 8 bone influences per vertex may be used.
		By default, only 4 bone influences are used ([constant SKIN_4_WEIGHTS]).
		[b]Note:[/b] This function takes an enum, not the exact number of weights.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(618679515)
	@:hash_compatibility(null)
	@:nativeName("set_skin_weight_count")
	public function set_skin_weight_count(count:godot.SurfaceTool_SkinWeightCount):Void;
	/**
		By default, returns [constant SKIN_4_WEIGHTS] to indicate only 4 bone influences per vertex are used.
		Returns [constant SKIN_8_WEIGHTS] if up to 8 influences are used.
		[b]Note:[/b] This function returns an enum, not the exact number of weights.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1072401130)
	@:hash_compatibility(null)
	@:nativeName("get_skin_weight_count")
	public function get_skin_weight_count():godot.SurfaceTool_SkinWeightCount;
	/**
		Sets the color format for this custom [param channel_index]. Use [constant CUSTOM_MAX] to disable.
		Must be invoked after [method begin] and should be set before [method commit] or [method commit_to_arrays].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4087759856.)
	@:hash_compatibility(null)
	@:nativeName("set_custom_format")
	@:argMeta(0, ":meta"("int32"))
	public function set_custom_format(@:meta("int32") channel_index:Int, format:godot.SurfaceTool_CustomFormat):Void;
	/**
		Returns the format for custom [param channel_index] (currently up to 4). Returns [constant CUSTOM_MAX] if this custom channel is unused.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(839863283)
	@:hash_compatibility(null)
	@:nativeName("get_custom_format")
	@:argMeta(0, ":meta"("int32"))
	public function get_custom_format(@:meta("int32") channel_index:Int):godot.SurfaceTool_CustomFormat;
	/**
		Called before adding any vertices. Takes the primitive type as an argument (e.g. [constant Mesh.PRIMITIVE_TRIANGLES]).
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2230304113.)
	@:hash_compatibility(null)
	@:nativeName("begin")
	public function begin(primitive:godot.Mesh_PrimitiveType):Void;
	/**
		Specifies the position of current vertex. Should be called after specifying other vertex properties (e.g. Color, UV).
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3460891852.)
	@:hash_compatibility(null)
	@:nativeName("add_vertex")
	public function add_vertex(vertex:godot.Vector3):Void;
	/**
		Specifies a [Color] to use for the [i]next[/i] vertex. If every vertex needs to have this information set and you fail to submit it for the first vertex, this information may not be used at all.
		[b]Note:[/b] The material must have [member BaseMaterial3D.vertex_color_use_as_albedo] enabled for the vertex color to be visible.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2920490490.)
	@:hash_compatibility(null)
	@:nativeName("set_color")
	public function set_color(color:godot.Color):Void;
	/**
		Specifies a normal to use for the [i]next[/i] vertex. If every vertex needs to have this information set and you fail to submit it for the first vertex, this information may not be used at all.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3460891852.)
	@:hash_compatibility(null)
	@:nativeName("set_normal")
	public function set_normal(normal:godot.Vector3):Void;
	/**
		Specifies a tangent to use for the [i]next[/i] vertex. If every vertex needs to have this information set and you fail to submit it for the first vertex, this information may not be used at all.
		[b]Note:[/b] Even though [param tangent] is a [Plane], it does not directly represent the tangent plane. Its [member Plane.x], [member Plane.y], and [member Plane.z] represent the tangent vector and [member Plane.d] should be either [code]-1[/code] or [code]1[/code]. See also [constant Mesh.ARRAY_TANGENT].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3505987427.)
	@:hash_compatibility(null)
	@:nativeName("set_tangent")
	public function set_tangent(tangent:godot.Plane):Void;
	/**
		Specifies a set of UV coordinates to use for the [i]next[/i] vertex. If every vertex needs to have this information set and you fail to submit it for the first vertex, this information may not be used at all.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(743155724)
	@:hash_compatibility(null)
	@:nativeName("set_uv")
	public function set_uv(uv:godot.Vector2):Void;
	/**
		Specifies an optional second set of UV coordinates to use for the [i]next[/i] vertex. If every vertex needs to have this information set and you fail to submit it for the first vertex, this information may not be used at all.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(743155724)
	@:hash_compatibility(null)
	@:nativeName("set_uv2")
	public function set_uv2(uv2:godot.Vector2):Void;
	/**
		Specifies an array of bones to use for the [i]next[/i] vertex. [param bones] must contain 4 integers.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3614634198.)
	@:hash_compatibility(null)
	@:nativeName("set_bones")
	public function set_bones(bones:godot.PackedInt32Array):Void;
	/**
		Specifies weight values to use for the [i]next[/i] vertex. [param weights] must contain 4 values. If every vertex needs to have this information set and you fail to submit it for the first vertex, this information may not be used at all.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2899603908.)
	@:hash_compatibility(null)
	@:nativeName("set_weights")
	public function set_weights(weights:godot.PackedFloat32Array):Void;
	/**
		Sets the custom value on this vertex for [param channel_index].
		[method set_custom_format] must be called first for this [param channel_index]. Formats which are not RGBA will ignore other color channels.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2878471219.)
	@:hash_compatibility(null)
	@:nativeName("set_custom")
	@:argMeta(0, ":meta"("int32"))
	public function set_custom(@:meta("int32") channel_index:Int, custom_color:godot.Color):Void;
	/**
		Specifies the smooth group to use for the [i]next[/i] vertex. If this is never called, all vertices will have the default smooth group of [code]0[/code] and will be smoothed with adjacent vertices of the same group. To produce a mesh with flat normals, set the smooth group to [code]-1[/code].
		[b]Note:[/b] This function actually takes a [code]uint32_t[/code], so C# users should use [code]uint32.MaxValue[/code] instead of [code]-1[/code] to produce a mesh with flat normals.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_smooth_group")
	@:argMeta(0, ":meta"("uint32"))
	public function set_smooth_group(@:meta("uint32") index:Int):Void;
	/**
		Inserts a triangle fan made of array data into [Mesh] being constructed.
		Requires the primitive type be set to [constant Mesh.PRIMITIVE_TRIANGLES].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2235017613.)
	@:hash_compatibility([297960074])
	@:nativeName("add_triangle_fan")
	@:argMeta(1, ":default_value"("PackedVector2Array()"))
	#if gdscript @:argMeta(1, ":noNullPad"("PackedVector2Array()")) #end
	@:argMeta(2, ":default_value"("PackedColorArray()"))
	#if gdscript @:argMeta(2, ":noNullPad"("PackedColorArray()")) #end
	@:argMeta(3, ":default_value"("PackedVector2Array()"))
	#if gdscript @:argMeta(3, ":noNullPad"("PackedVector2Array()")) #end
	@:argMeta(4, ":default_value"("PackedVector3Array()"))
	#if gdscript @:argMeta(4, ":noNullPad"("PackedVector3Array()")) #end
	@:argMeta(5, ":default_value"("Array[Plane]([])"))
	#if gdscript @:argMeta(5, ":noNullPad"("[]")) #end
	public function add_triangle_fan(vertices:godot.PackedVector3Array, @:default_value("PackedVector2Array()") #if gdscript @:noNullPad("PackedVector2Array()") #end ?uvs:godot.PackedVector2Array, @:default_value("PackedColorArray()") #if gdscript @:noNullPad("PackedColorArray()") #end ?colors:godot.PackedColorArray, @:default_value("PackedVector2Array()") #if gdscript @:noNullPad("PackedVector2Array()") #end ?uv2s:godot.PackedVector2Array, @:default_value("PackedVector3Array()") #if gdscript @:noNullPad("PackedVector3Array()") #end ?normals:godot.PackedVector3Array, @:default_value("Array[Plane]([])") #if gdscript @:noNullPad("[]") #end ?tangents:Array<godot.Plane>):Void;
	/**
		Adds a vertex to index array if you are using indexed vertices. Does not need to be called before adding vertices.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("add_index")
	@:argMeta(0, ":meta"("int32"))
	public function add_index(@:meta("int32") index:Int):Void;
	/**
		Shrinks the vertex array by creating an index array. This can improve performance by avoiding vertex reuse.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("index")
	public function index():Void;
	/**
		Removes the index array by expanding the vertex array.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("deindex")
	public function deindex():Void;
	/**
		Generates normals from vertices so you do not have to do it manually. If [param flip] is [code]true[/code], the resulting normals will be inverted. [method generate_normals] should be called [i]after[/i] generating geometry and [i]before[/i] committing the mesh using [method commit] or [method commit_to_arrays]. For correct display of normal-mapped surfaces, you will also have to generate tangents using [method generate_tangents].
		[b]Note:[/b] [method generate_normals] only works if the primitive type is set to [constant Mesh.PRIMITIVE_TRIANGLES].
		[b]Note:[/b] [method generate_normals] takes smooth groups into account. To generate smooth normals, set the smooth group to a value greater than or equal to [code]0[/code] using [method set_smooth_group] or leave the smooth group at the default of [code]0[/code]. To generate flat normals, set the smooth group to [code]-1[/code] using [method set_smooth_group] prior to adding vertices.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(107499316)
	@:hash_compatibility(null)
	@:nativeName("generate_normals")
	@:argMeta(0, ":default_value"("false"))
	#if gdscript @:argMeta(0, ":noNullPad"("false")) #end
	public function generate_normals(@:default_value("false") #if gdscript @:noNullPad("false") #end flip:Bool = false):Void;
	/**
		Generates a tangent vector for each vertex. Requires that each vertex already has UVs and normals set (see [method generate_normals]).
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("generate_tangents")
	public function generate_tangents():Void;
	/**
		Optimizes triangle sorting for performance. Requires that [method get_primitive_type] is [constant Mesh.PRIMITIVE_TRIANGLES].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("optimize_indices_for_cache")
	public function optimize_indices_for_cache():Void;
	/**
		Returns the axis-aligned bounding box of the vertex positions.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1068685055)
	@:hash_compatibility(null)
	@:nativeName("get_aabb")
	public function get_aabb():godot.AABB;
	/**
		Generates an LOD for a given [param nd_threshold] in linear units (square root of quadric error metric), using at most [param target_index_count] indices.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1938056459)
	@:hash_compatibility([1894448909])
	@:nativeName("generate_lod")
	@:argMeta(0, ":meta"("float"))
	@:argMeta(1, ":meta"("int32"))
	@:argMeta(1, ":default_value"("3"))
	#if gdscript @:argMeta(1, ":noNullPad"("3")) #end
	public function generate_lod(@:meta("float") nd_threshold:Float, @:meta("int32") @:default_value("3") #if gdscript @:noNullPad("3") #end target_index_count:Int = 3):godot.PackedInt32Array;
	/**
		Sets [Material] to be used by the [Mesh] you are constructing.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2757459619.)
	@:hash_compatibility(null)
	@:nativeName("set_material")
	public function set_material(material:godot.Material):Void;
	/**
		Returns the type of mesh geometry, such as [constant Mesh.PRIMITIVE_TRIANGLES].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(768822145)
	@:hash_compatibility(null)
	@:nativeName("get_primitive_type")
	public function get_primitive_type():godot.Mesh_PrimitiveType;
	/**
		Clear all information passed into the surface tool so far.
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
		Creates a vertex array from an existing [Mesh].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1767024570)
	@:hash_compatibility(null)
	@:nativeName("create_from")
	@:argMeta(1, ":meta"("int32"))
	public function create_from(existing:godot.Mesh, @:meta("int32") surface:Int):Void;
	/**
		Creates this SurfaceTool from existing vertex arrays such as returned by [method commit_to_arrays], [method Mesh.surface_get_arrays], [method Mesh.surface_get_blend_shape_arrays], [method ImporterMesh.get_surface_arrays], and [method ImporterMesh.get_surface_blend_shape_arrays]. [param primitive_type] controls the type of mesh data, defaulting to [constant Mesh.PRIMITIVE_TRIANGLES].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1894639680)
	@:hash_compatibility(null)
	@:nativeName("create_from_arrays")
	@:argMeta(1, ":default_value"("Mesh.PrimitiveType.PRIMITIVE_TRIANGLES"))
	#if gdscript @:argMeta(1, ":noNullPad"("Mesh.PrimitiveType.PRIMITIVE_TRIANGLES")) #end
	public function create_from_arrays(arrays:GodotArray, @:default_value("Mesh.PrimitiveType.PRIMITIVE_TRIANGLES") #if gdscript @:noNullPad("Mesh.PrimitiveType.PRIMITIVE_TRIANGLES") #end primitive_type:godot.Mesh_PrimitiveType = godot.Mesh_PrimitiveType.PRIMITIVE_TRIANGLES):Void;
	/**
		Creates a vertex array from the specified blend shape of an existing [Mesh]. This can be used to extract a specific pose from a blend shape.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1306185582)
	@:hash_compatibility(null)
	@:nativeName("create_from_blend_shape")
	@:argMeta(1, ":meta"("int32"))
	public function create_from_blend_shape(existing:godot.Mesh, @:meta("int32") surface:Int, blend_shape:String):Void;
	/**
		Append vertices from a given [Mesh] surface onto the current vertex array with specified [Transform3D].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2217967155.)
	@:hash_compatibility(null)
	@:nativeName("append_from")
	@:argMeta(1, ":meta"("int32"))
	public function append_from(existing:godot.Mesh, @:meta("int32") surface:Int, transform:godot.Transform3D):Void;
	/**
		Returns a constructed [ArrayMesh] from current information passed in. If an existing [ArrayMesh] is passed in as an argument, will add an extra surface to the existing [ArrayMesh].
		The [param flags] argument can be the bitwise OR of [constant Mesh.ARRAY_FLAG_USE_DYNAMIC_UPDATE], [constant Mesh.ARRAY_FLAG_USE_8_BONE_WEIGHTS], or [constant Mesh.ARRAY_FLAG_USES_EMPTY_VERTEX_ARRAY].
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4107864055.)
	@:hash_compatibility(null)
	@:nativeName("commit")
	@:argMeta(0, ":default_value"("null"))
	#if gdscript @:argMeta(0, ":noNullPad"("null")) #end
	@:argMeta(1, ":meta"("uint64"))
	@:argMeta(1, ":default_value"("0"))
	#if gdscript @:argMeta(1, ":noNullPad"("0")) #end
	public function commit(@:default_value("null") #if gdscript @:noNullPad("null") #end existing:godot.ArrayMesh = null, @:meta("uint64") @:default_value("0") #if gdscript @:noNullPad("0") #end flags:Int = 0):godot.ArrayMesh;
	/**
		Commits the data to the same format used by [method ArrayMesh.add_surface_from_arrays], [method ImporterMesh.add_surface], and [method create_from_arrays]. This way you can further process the mesh data using the [ArrayMesh] or [ImporterMesh] APIs.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2915620761.)
	@:hash_compatibility(null)
	@:nativeName("commit_to_arrays")
	public function commit_to_arrays():GodotArray;
}