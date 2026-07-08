/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("EditorSceneFormatImporter.ImportFlags") #end @:is_bitfield(true) extern enum EditorSceneFormatImporter_ImportFlags {
	/**
		Unused flag (this has no effect when enabled).
	**/
	IMPORT_SCENE();
	/**
		Import animations from the 3D scene. When importing a scene as an [AnimationLibrary], this flag is always enabled.
	**/
	IMPORT_ANIMATION();
	/**
		Unused flag (this has no effect when enabled).
	**/
	IMPORT_FAIL_ON_MISSING_DEPENDENCIES();
	/**
		If [code]true[/code], generate vertex tangents using [url=http://www.mikktspace.com/]Mikktspace[/url] if the input meshes don't have tangent data. When possible, it's recommended to let the 3D modeling software generate tangents on export instead of relying on this option. Tangents are required for correct display of normal and height maps, along with any material/shader features that require tangents.
		If you don't need material features that require tangents, disabling this can reduce output file size and speed up importing if the source 3D file doesn't contain tangents.
	**/
	IMPORT_GENERATE_TANGENT_ARRAYS();
	/**
		If checked, use named [Skin]s for animation. The [MeshInstance3D] node contains 3 properties of relevance here: a skeleton [NodePath] pointing to the [Skeleton3D] node (usually [code]..[/code]), a mesh, and a skin:
		- The [Skeleton3D] node contains a list of bones with names, their pose and rest, a name, and a parent bone.
		- The mesh is all of the raw vertex data needed to display a mesh. In terms of the mesh, it knows how vertices are weight-painted and uses some internal numbering often imported from 3D modeling software.
		- The skin contains the information necessary to bind this mesh onto this Skeleton3D. For each of the internal bone IDs chosen by the 3D modeling software, it contains two things. Firstly, a matrix known as the Bind Pose Matrix, Inverse Bind Matrix, or IBM for short. Secondly, the [Skin] contains each bone's name (if this flag is enabled), or the bone's index within the [Skeleton3D] list (if this flag is disabled).
		Together, this information is enough to tell Godot how to use the bone poses in the [Skeleton3D] node to render the mesh from each [MeshInstance3D]. Note that each [MeshInstance3D] may share binds, as is common in models exported from Blender, or each [MeshInstance3D] may use a separate [Skin] object, as is common in models exported from other tools such as Maya.
	**/
	IMPORT_USE_NAMED_SKIN_BINDS();
	/**
		Ignore meshes and materials on import. When importing a scene as an [AnimationLibrary], this flag is always enabled.
	**/
	IMPORT_DISCARD_MESHES_AND_MATERIALS();
	/**
		If [code]true[/code], mesh compression will not be used. Consider enabling if you notice blocky artifacts in your mesh normals or UVs, or if you have meshes that are larger than a few thousand meters in each direction.
	**/
	IMPORT_FORCE_DISABLE_MESH_COMPRESSION();
}